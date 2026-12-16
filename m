Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386300;
	b=PCFdXrl4gsyxFjADSSyptb+vtXkzQI+A64GdJbY7VdBAG2Bohl/QNiL4zgrkSgyc3w0G
	 Kuh8B1GOmbmfGM/U5DO3MALJ5xcvkdNNTFsMLonYGzsCb1EdiY9VFQ5EVno3u4rIyrjoW
	 s+9yfS6WmYDQLj6A1V0zOVhtbQ27IMrm/1WICNJWp0oJ020wU/s5mNguYRhKY3TJ3az7C
	 bdO6Zi+z8KTAV2ZwdEP4fgk395AnKk9if0Nx/kEOk6xUx2USZx8IJJJcGqTASXPVuTr3A
	 lAyqmFwjpaFjWA3VYtF5c9s1K3KYro1LWBPaJkaBTnId+R+5sd9+ELhtl4JL5z16MfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6ejUlbJ5eiqcmmOrdfOHobFbNE6VfJCZ9LiQB+SEzQM=;
	b=GCbF5BdOOcd1/iY7G4Rdbpv4dCAFmAlsZ+f3OX/En08JglYt0CzuZU6WMIfIEvW8lzye
	 pHNcuXEwzFSwr6/vR8SCskJtHpu0SRsVYcbE8rZhhzYEMsDZYx6lMkkm0bibjob6zupTe
	 n5VQdzDOxZVVjXDyD/bAQ/MHMQf5zcNcLhcj2/uo5NkrhydOvAW23U7Y4yQ6xe+gsLM5x
	 FwUCMcrFDFYvy0mhTeyBYmrlqyVAf9H3xJJsQHLMFR3zje8gUVvBlAobccKXMTfBoO1ii
	 BdKCvJ/VVg6etrY82QOc8Mp9JzirVYNgqvQGoTsIZZDRt6B0hNgRRM4rJ0WakBsWqEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfmhCCWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D544606A336;
	Wed, 16 Dec 2026 01:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfmhCCWG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797386300;
	b=TtNYVjPpL8LNTnmfUGG0as2oW69glSb9hHipB/poHE15ZRGAqG83eJ7tGVyq5VroI/JK
	 Q2xc1GFFhbxNZM4fcoMMmbienMlGyAIKsVdLOWYRD0sQ9JNCRAgJxRIt8W0GGC+qlO2Qh
	 B6XhmlBIBly5hMjWup5fS33l7vte3OYmGjir8EQY2BYtLawZ35tqL12Si0V3ujFgYcs1c
	 qf4IrUAWOveHpawTYnBG0KX067kAo5rwcY81RpHr4+ftNX/tIF0s2POWmlOU5i7X5x6sY
	 8JM81fQkUiYcNqPcbS2GIXevHEOaUBZvTQcn2wX59esqxdRAKfmZBEH6flxItyvJw0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797386300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6ejUlbJ5eiqcmmOrdfOHobFbNE6VfJCZ9LiQB+SEzQM=;
	b=AxHfepMO/qly8Ajw1x48PkKQ5SoeARrD7V6Hz9E2pGfxr3CMtT6l38F+zdjHNt5KQGmf
	 Teb5Ws18God3Vk800Z58U1h+xdca9p+RAy+ZH8WoqHtfWIv4K/i/tYlhmORW5tC4jP5Nn
	 v6B3dczIw93AhoqR5S9EcvLUYPKgxmNnIJ6CHRfPv1cyypl87SeVo3OQcGBv5c558DH3Q
	 upc9UbQTKMe4IOeerM7c5SsbJN5kG/hGHVD8JZ8HxjiO8Y7klm6WFrLulAkhksD3tdbP9
	 yAr/54wIqMcvABN5JTklYaPo/4hZiuyen4L9ZoVvT50zirgF8I+snA7iNM9DuA9Zrww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A05151F01568;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386300;
	bh=6ejUlbJ5eiqcmmOrdfOHobFbNE6VfJCZ9LiQB+SEzQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OfmhCCWGiUYb+Z7iymfoXpCO1ZFlC83ye1ViHNexSUIfXIZFsfcBu1Tevr+5pyvPo
	 gpWi6pCFFmODWLbaJaPR0c5rp+qVClhTpitWk3ifXUOqPVxJ3yNTBd5xOUacOwUTGn
	 5+wdzx5Sm6Az28fSfbws31u4jHA2/gJ/UyyNLIzikh2X9PV9Sh4QRsXvELrb+/bdIn
	 IbWqMh00HyeL73j66TnJXtyDgyS0jPPtquaTFNVOcYYpVDNcbenrYckKYAp9e/gghw
	 SLSqe+LDYPQqaEGnMpMdnJVwOkOVv0bP3A3Is1zxeWHaC9XVoy9sQpOBXD3ndTQW1u
	 DUNwnRVXYfDzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 292F854443;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 02:58:06 +0100
Subject: [PATCH v3 3/4] ceph: tell the MDS when a closed file no longer
 wants Fr or Fw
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
Message-Id: <20261216-ceph-drop-stale-wanted-v3-3-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797386296; l=4218;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Do7OIfzqxMg8OzNBFYFigOHf7N/s6ZoQbVrdlFuRF5o=;
 b=68WE0VGhfn9jps1dYW/IDOja0x91SO0i1HQSURpjlt06Kd6E3veYvMhVwr5xOJW97q0T6Faqh
 pdtOea8EMQ9AfbAct7szr/Bdq8mFN0LKcNb5aihvcUa3F4Eeu+GE4Ai
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 8bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_check_caps() skips a cap whose issued caps are all ones we retain.
Since commit fdac94fab799 ("ceph: skip updating 'wanted' caps if caps
are already issued") this holds even when the MDS still has a 'wanted'
mask we dropped long ago.  After a file opened for reading is closed,
we may keep the inode with only Fr and shared caps issued, and then
never tell the MDS that we no longer want Fr.

The MDS counts every client wanting Fr or a write cap as a user of the
file.  If another client keeps the file open for writing, no loner is
chosen and the filelock stays in MIX for as long as we keep the inode
cached.  The writer has no Fb, so every write() goes to the OSDs
synchronously.  A single "tail" of a log file from a second mount made
the writer of that file over 1000 times slower until the reader
dropped its caches.

Send the cap message when the MDS still has Fr or a write cap in the
'wanted' mask of a regular file that we no longer want, unless we hold
Fc.  The MDS has to revoke Fc from us before another client can get
Fw, and our response to that revoke tells it what we want, so these
files need no message of their own.  Without this exception, reading
2000 files by path on a fresh mount sent 2000 more cap messages to the
MDS; with it, none.  Reopening an inode whose caps are still issued
tells the MDS nothing, as before, so this does not bring back the two
messages the commit above avoided.

The closed file is only checked again at caps_wanted_delay_max, so the
writer gets Fb back about 60 s after the "tail".  Two noshare mounts
on one VM, 1 MDS, 3 OSDs, 64 byte writes on mount A, one "tail" of the
file on mount B:

  +--------+---------------+-----------------------------------+
  |        | before "tail" | after "tail"                      |
  | kernel | ops/s         | ops/s                             |
  +--------+---------------+-----------------------------------+
  | before | ~120,000      | ~85, as long as the test ran      |
  | after  | ~120,000      | ~110,000, from 60 s after "tail"  |
  +--------+---------------+-----------------------------------+

Fixes: fdac94fab799 ("ceph: skip updating 'wanted' caps if caps are already issued")
Cc: stable@vger.kernel.org
Reported-by: PATRICK BÉGOU <patrick.begou@univ-grenoble-alpes.fr>
Link: https://tracker.ceph.com/issues/83627
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 369b5e84cef5..8ccfa5ac446c 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2375,6 +2375,25 @@ bool __ceph_should_report_size(struct ceph_inode_info *ci)
 	return false;
 }
 
+/*
+ * Does the mds still think we want to read or write a file that is no
+ * longer open here?  It counts every client wanting Fr or a write cap as
+ * a user of the file, so it keeps the filelock in MIX and no other
+ * client gets Fb or Fc back.  This only looks at bits the mds was told
+ * about, so reopening an inode whose caps are still issued sends no
+ * update.
+ *
+ * Not while we hold Fc, though: before another client can get Fw, the
+ * mds has to revoke Fc from us, and our response tells it what we want.
+ * So reading many files does not cost a cap message per file.
+ */
+static bool mds_wants_unused_file_caps(int issued, int mds_wanted, int want)
+{
+	if (issued & CEPH_CAP_FILE_CACHE)
+		return false;
+	return mds_wanted & ~want & (CEPH_CAP_ANY_WR | CEPH_CAP_FILE_RD);
+}
+
 /*
  * Swiss army knife function to examine currently used and wanted
  * versus held caps.  Release, flush, ack revoked caps to mds as
@@ -2631,6 +2650,15 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 				goto ack;
 		}
 
+		/*
+		 * The caps we hold may all be ones we retain, but the mds
+		 * may still think we read or write the file.  Tell it.
+		 */
+		if (!S_ISDIR(inode->i_mode) &&
+		    mds_wants_unused_file_caps(cap->issued, cap->mds_wanted,
+					       want))
+			goto ack;
+
 		/* things we might delay */
 		if ((cap->issued & ~retain) == 0)
 			continue;     /* nope, all good */

-- 
2.53.0


