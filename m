Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096842;
	b=0srKGqGXVSCBROYGtodGpwyk56F7j4SfpniPfBJTmspLX6S4hpvRt95YFg4F/mC5FMgt
	 B/W7RgbDDdoOxGr86pNGG4QJ+mh7s3n5NYMExwNzK14dGdZvh3mgRQsqSL/ci4/24WqZF
	 KOW5RtJlrn7JUbvEHvETnKfz7UqxPFnz8h7jGYPdNfr8V+coU5FMt/SKyuT9BZDG+ez9X
	 rRD1ujE00FjqQUbBV4WWs9Y/gzjUGb0xD19FqflYsoyQKR+WRfyMe3gNyYNcUbYQoc0jW
	 uBBEt7w0Hz0f6UPB9DsZystkNYkXNoxPvlzd/sfL2JIHWucv73iTHwpg7S14jsPB4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096842;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=gnKJCpNMyvmU+Xuc/BbpbF9wyrl21Z7cM6T1zS2Dk+w=;
	b=pqSXaJE+i16YOD50A1rlKWb9O66RjuEtJl1nbZE1Wgby3ko/WYKh1YztNgr6gv+QjiF+
	 I/vuHkMfcBYyZZPUWndFT29jJUn8Mvb5wBSfhQylFzdI3aDaGbjULop3u62EoL280j/EU
	 o2Zpg1uC9u/gtN7CPlw3vKRqatklov0mvJe7iZGA3HKwSbTzGBaVRvoNMrTUIBoE35zyx
	 uJ2oBEwbvz5zPExO3RJsIrhmiM4P7NlVB65RJVdGV4XSlSHceQIwsD44w+C35uP97QGTB
	 m8DWqTvIVHr60IlsYWgzmhFI8z3NXeqJtg+KjoYORLoc8HZf11S/8yXE9yDKD7Mjwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB81606A31A;
	Thu, 24 Dec 2026 07:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jw0dK1rYMz5Z5T;
	Thu, 24 Dec 2026 15:20:37 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] ceph: drop failed writeback folios and report wb errors on close()
Date: Thu, 24 Dec 2026 15:20:36 +0800
X-Mailer: git-send-email 2.48.1
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 15:20:37 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2CC7C5.000 by FangMail milter!
X-FangMail-Envelope: 1798096837/4jw0dK1rYMz5Z5T/6B2CC7C5.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798096837.6B2CC7C5.000
X-FangMail-Outinfo: 1798096837/6B2CC7C5.000/4jw0dK1rYMz5Z5T/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798096837.6B2CC7C5.000.4jw0dK1rYMz5Z5T@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2CC7C5.000/4jw0dK1rYMz5Z5T

When an asynchronous writeback request fails in writepages_finish() (for
example, when ceph_osdc_abort_on_full() aborts in-flight writes with
-ENOSPC upon receiving an OSDMap with CEPH_POOL_FLAG_FULL),
writepages_finish() records the error via mapping_set_error() and ends
writeback, but leaves the folios in the page cache as clean and uptodate
whenever CEPH_CAP_FILE_CACHE is still held.

This leads to two issues:

1. Local readers on the writer client continue to read the unwritten data
   from the clean page cache as if it were persisted, while other clients
   (or reads after cache eviction) read zeros from the missing RADOS
   extents.
2. Because ceph_file_fops does not implement .flush, close() never checks
   the mapping's writeback error state and silently returns 0 even when
   asynchronous writeback has already failed with -ENOSPC or -EIO.

Fix this by:
- Removing failed folios from the page cache in writepages_finish() when
  rc < 0.
- Implementing ceph_flush() in ceph_file_fops to check for any recorded
  writeback errors via filemap_check_wb_err() when closing a writable
  file, without forcing synchronous writeback or advancing f_wb_err (so
  closing a dup'd fd will not hide errors from a subsequent fsync()).

Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/addr.c | 2 +-
 fs/ceph/file.c | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 1d7d488b52e9..b7fbb086e71e 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1282,7 +1282,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 	 * page truncation thread, possibly losing some data that
 	 * raced its way in
 	 */
-	remove_page = !(ceph_caps_issued(ci) &
+	remove_page = rc < 0 || !(ceph_caps_issued(ci) &
 			(CEPH_CAP_FILE_CACHE|CEPH_CAP_FILE_LAZYIO));
 
 	if (num_ops > 1 &&
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..5f24e0ec7522 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1020,6 +1020,14 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 	return err;
 }
 
+static int ceph_flush(struct file *file, fl_owner_t id)
+{
+	if ((file->f_mode & FMODE_WRITE) == 0)
+		return 0;
+
+	return filemap_check_wb_err(file->f_mapping, file->f_wb_err);
+}
+
 int ceph_release(struct inode *inode, struct file *file)
 {
 	struct ceph_client *cl = ceph_inode_to_client(inode);
@@ -3350,6 +3358,7 @@ static ssize_t ceph_copy_file_range(struct file *src_file, loff_t src_off,
 
 const struct file_operations ceph_file_fops = {
 	.open = ceph_open,
+	.flush = ceph_flush,
 	.release = ceph_release,
 	.llseek = ceph_llseek,
 	.read_iter = ceph_read_iter,
-- 
2.48.1

