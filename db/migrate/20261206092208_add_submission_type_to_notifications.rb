class AddSubmissionTypeToNotifications < ActiveRecord::Migration[7.1]
def up
    # 1. カラムを追加（既存データはすべてデフォルトの 0 になる）
    add_column :notifications, :submission_type, :integer, default: 0, null: false

    # 2. カラム情報を最新の状態に読み直す
    Notification.reset_column_information

    # 3. is_submission が true のものだけ 10（提出必要）に更新
    Notification.where(is_submission: true).update_all(submission_type: 10)
  end

  def down
    remove_column :notifications, :submission_type
  end
end
