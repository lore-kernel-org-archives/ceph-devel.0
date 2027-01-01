Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827597;
	b=jhfuk9HJiHPfD1M5JpILYjVSODSwVDltx1SUqSnET1vEicuTvfjUuJ59+S5v/HjhM7ic
	 YQszMTN59x7r2ibdqNNPIfsNCWS767jcB/a91otPaf291OuR6hg8Tai5hdwDIihLBFDZ7
	 lEKo+KCKFhTkijm9hUNERYFw5tczQlAYdF/yX8OHeEuZT0lP9SGKmSVmrw6x1lpDj4+t8
	 +fDDORjITdQTnvSGlXuQB3kyxApJBsvg9H8pE3QHvjZu1fXl7o2VUR2UejFTK0IHDmPqY
	 H4mtWS2+fAdIFIFNUV3bGXy8/TPI2/B3NKoGzCB3FKF3H11N69YtdxVYNLZXmqiXOkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UqPaV7sPSOvckxmbsbA6MRc2R5/BUkH5Iqdv7vbKk6U=;
	b=golWEM/JzvFdj7EPAvocE17k/3dGptujOddB0ipnTBvqv2gy7aC/ObGb0BiBL+ReoO9N
	 Flb3nxzZW54/hi/jbWksy2jgjjZ70BmcTnfCtFB9A4obzckfwxZe2tJduaOJHe5r64i6S
	 bIeR32uQdoHnmOoGKjYyCmJQeKwY5Vo7PPf75sevF2I5y1rSvv3lprdZfwxQnGW19J3lX
	 WUL4Xx5H24H9FjUNuJ53U5aM5bXU1mj4UuTZtFvDwGER6z4CNtiAjcqRUjNVzkHHzd09+
	 OsQg5YsKlmXGgtdf0lL5+ynXh47xBLUPoDLj9E2XZp90U/xzRclb6q1Me6j1yJK2dsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBYtztLk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64674606A69F;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBYtztLk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827597;
	b=S7Mhp+O75djQROnUAtDmW5wdTMOWE7nQUKxc7PzAmRRIGGj2iGboD8KZi98rGjeX9CkF
	 ePYzJcdjSNeesCR3riG3WxVnHZvJm/ZJDTrqbQpdFUljVlRThBT+1O7aZpFuv+n1V+OLH
	 KIfFM/48EjDYUtgKhltjPJXH7OT8+eGEASlqhkMvp6n9gmK3rb7QluT7h+bXvpdi+NyrQ
	 EFGCH/ILko0ogvurgpVzD9X7/D3DOFa/JoUi7L22iIJ5KXL0CPMkAc5HQwwU4/WFJdrak
	 Y1jakW/5idz90HHG28TEeZTsQcuOwBgjhxPuGm6QjvKzNW6cJML2a4eOnsjR91LxSAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827597;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UqPaV7sPSOvckxmbsbA6MRc2R5/BUkH5Iqdv7vbKk6U=;
	b=Se9Hn/kyHxK1Rlhth/uf2q5w1tL6mBtoYNVrBetrxj6KX2Yoi9Yi8Hg+Ek8EcpA/TUyb
	 JzEB4pMI3eUGKPf7hNjF6W1gJqO6ClXT6UAAqWvs7wrmsFOADTAbdV9WQoLp2aNyRPw5u
	 kLC9R2JkQm4MDJ80T15L6Vw7YIAMQ3/1Baimnf3MGyP/7cQXVhe8xWQ4VHxzkKYGUxEJ5
	 Q7NaBV92die8YiokBAm0mEIR/0n/gN4mUkA9MuNKV30xXpUaGYq4PhBYkva9//EC2G+Ig
	 4DTCaXvjtdvyjlFMAP7BoRqD0R30xDx4wqTJA6iLGicTVggAHOaKn++M5NiYjF2qh/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FA7A1F000D2;
	Fri,  1 Jan 2027 18:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827597;
	bh=UqPaV7sPSOvckxmbsbA6MRc2R5/BUkH5Iqdv7vbKk6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NBYtztLksuBt38E1isAfc5VLEwLlTQrq+G3aIkSX8+dzPTDTqqMI8VeyMX11l/8KR
	 H322cWaCbLfYI3WhT9Ph6MVEVbEjl7vaR1KBzm3deRfOP6XWppaKcwKz6RB/XgP2Ja
	 TYIjN5P9Ug1tux9tBE8kOmZvG+yFkFRPjkkUwOnEQyxTzxUD/jDPgRg1Z9AX+3sIE/
	 cc9QFUDS6wnWM5ynQDkpGawi5zJi3syJFYG5rmsMb/BfTVsQ9JBWyYIpmPF/9vL7Kv
	 DEPKxRXZQcwlxHRhEYVsiDO/XEHoiWBYqA1AVZkANbGIlvvQDEnB833taqasa6vFXs
	 mPrOzZvwXTlgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1CB7355151;
	Fri,  1 Jan 2027 18:19:56 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:45 +0000
Subject: [PATCH v4 18/30] ceph: read from the primary when the object
 version is needed
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-18-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=1928;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=Ml19fmZc9vemULof2cvIKRZ6ygzm6Ee+brWYXdUza8k=;
 b=yjmMkLTLg04p/ISIcvfmY5/v/sqSNPIXGXk61tFcX7mMXVtA+KyrzcELCvgLDYepj67grOMUy
 4dfJtBHhL+sABm8tPQA/qFd7bfKMk74Oj+NntAh7zjWwjKyLkJqwQkk
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The fscrypt read-modify-write in ceph_sync_write() and the fscrypt
truncate (through __ceph_sync_read() with last_objver) take the object
version from the reply to a read and assert it on the write that
follows.  With EC direct reads, added later in this series, such a
read can be served by a shard other than the primary or split across
several shards, and the version in the reply is then not the object's.

Clear the replica read flags on these reads, so that they always go to
the primary.  That takes them off the replicas of a replicated pool as
well, where the version would have been right: they are two reads in a
truncate or a partial-block write of an encrypted file.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 fs/ceph/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 98ccdf02e176..3b25a5b4b47e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1143,6 +1143,11 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 			break;
 		}
 
+		/* only the primary can be trusted with the object version */
+		if (last_objver)
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 		/* adjust len downward if the request truncated the len */
 		if (off + len > read_off + read_len)
 			len = read_off + read_len - off;
@@ -1895,6 +1900,10 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
 				break;
 			}
 
+			/* assert_ver must come from the primary */
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 			/* Something is misaligned! */
 			if (read_len != CEPH_FSCRYPT_BLOCK_SIZE) {
 				ceph_osdc_put_request(req);

-- 
Git-155)


