Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169442;
	b=bvwq/sj4QkT5oYVSFY0bGW7YIlhZMX+G8Yg+8uT7JQLYsj+FH1uk2uHAbuV3kyHASYc7
	 bQXyReSsyFLM2POeC03J9kDwgGlGo7wC7eXwlsgeuDz8VAHw09QUECKmvEeFdHUXiGxqc
	 q+/rQv6rOnzfZ1BOVjcvQvx6IPgpBi6xodCCf1fmDhBcZGzMU9mycxbmq+M0krS2neMFT
	 yvUjYZbB6dAXAqzw7OICloc8s2lFo9Y2yZQtd9edabFiUK/bit98EalfQd5LS2ZUU8FZN
	 UMdBnLne4seZprPIUXcTFO6kQsPEzG0sFKW+VxPnIcwzFNSzYU0UU2ak6+xT8ThQIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169442;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=EIj186Xu/PXKMpMLvyGM2oX32Qi/trBJcMhFeRa/SzQ=;
	b=n8KaXJ9rhPPcyOAPZtKnh1vo7pKDhRElvJ0l9Sct6OL0+A91KzB6Mf4yslH0p7HOSBsX
	 sP8n8zE31PRlsRZ8IEJL/MbYnpRR3S6eAkvNVzipnB4zD99TXRXj6f+d3HLMMsjF+uABv
	 EdRDVt4QxUYrIpBAIQymFcuumeL6sIH1XkW/4whuDwut5a7y5vBFXlUTgDF0QfLyqrh2I
	 +QFLPBpLnPutBNfHAE9LZ6NftxcbWbCQJjOuvydZEt0lN0VqQFOnm09wSiNeM09KXz2IV
	 fNk+fKx/9WhHADwyA6yrFZZUbkV3z9WAzYQ93VbNN7fiJToIg/PIesVT0Kfs1w6PmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4932606A320;
	Fri, 25 Dec 2026 03:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4932606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwWTW02n9z22Vg;
	Fri, 25 Dec 2026 11:30:38 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2 2/2] ceph: preserve writeback error on cap flush error in ceph_fsync()
Date: Fri, 25 Dec 2026 11:30:34 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261225033034.350385-1-dlzhangak@isoftstone.com>
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 11:30:39 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DE35B.001 by FangMail milter!
X-FangMail-Envelope: 1798169439/4jwWTW02n9z22Vg/6B2DE35B.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798169439.6B2DE35B.001
X-FangMail-Outinfo: 1798169439/6B2DE35B.001/4jwWTW02n9z22Vg/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE35B.001/4jwWTW02n9z22Vg

In ceph_fsync(), if waiting for dirty cap flushes is interrupted by a
signal, 'err' (-ERESTARTSYS) unconditionally overwrites the writeback
error already captured in 'ret' from file_write_and_wait_range().
Because file->f_wb_err was already consumed, the restarted fsync()
returns 0 and silently loses the writeback error.

Only assign 'err' to 'ret' when '!ret'.

Fixes: f4b97866223b ("ceph: track and report error of async metadata operation")
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/caps.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 9eebc8bc0162..373b09027d76 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2727,7 +2727,7 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 					caps_are_flushed(inode, flush_tid));
 	}
 
-	if (err < 0)
+	if (err < 0 && !ret)
 		ret = err;
 
 	err = file_check_and_advance_wb_err(file);
-- 
2.48.1

