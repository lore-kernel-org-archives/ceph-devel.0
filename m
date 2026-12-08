Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718553;
	b=hCHelTE5dGTjNe6f7Z1rehgOg84CeIZQMRcvq8i60wDyBTc4p5F3BlRfA0zNQazNtswv
	 xyqURqJVADoG3HMcung/c2b/cVLoFtyzWyDApdq51aK8hf3BuiobUpbPhqv2QkuOciNfU
	 /61sqx9h+sIcFte+yrhNTiO26j/MZgq3crOMD2tAyXGK4QdsUrChzgaotUhJbbRDIXW7U
	 igcHhwCIujIjYbqoA8mPT1nbZCGKHu+rxMlTw9bbUKv5pXbjpscbDpjWnYEdyj5WceQZc
	 ctvl1WtfOkcz6WO8d4JmTil5mKmwKVjBO5qIbEqz8ABK/1nzZKKjk5G/izaAUpzjgHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718553;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OCrHUCaz1QKVkKKSmhFoM28pDHtc4ZA5LViw1DxjNNI=;
	b=Mjx6cZ4cmXr3LXzaHMCOjtCstsUV9nx8+HXND3A684gIIO4A93hXkbD21G9AD4TAUyl8
	 aAtIrld1uAcqFkAR+6iW3AxnY7EZHK6QeD7F4KH2ZJae1yE/72cYIwvQx7Ur9D22B2y9S
	 EOwxEvUEucl5z0c+XtUf7u0wX0bd/tXublHKbxIxWwR80qWIzSgASqsj6YIllVmzHmvMW
	 bZoUXYfPFuKrnZShGaZvT46yVQvSqxCplRoTbF7m6maV0N+nahWJqbDTWtsj9NNU0ISIP
	 3j3rE5Vu2SKYI+caF4oFIVlexC14pty2TdxfOtsk11a6L7j9GKzzhjEA0TiYCP9EDTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDdTQT8v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03E3606A33A;
	Tue,  8 Dec 2026 08:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDdTQT8v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796718553;
	b=sRLMIOaovyAKcbSRpduo8x+HqfPIDbMJ/8BPXj7LSvEqr/ke2chRtEG7hUfJHGSK+0NV
	 t4EF2w9Da9We0taArDhRO2w8qd9ANpXPcTNM3pndfphsCuNecisGk59hhtzbnSX8rzZ8L
	 i2ksGUDOI5xn2ZLrR2st8zF992+RLmDE+5YmSVIBSrSIjYhGh0tfwchzhRpkm+7gyWD1i
	 vW69bPLxbAg+3SpTrlLPLTfSUTLdaGUD7onNtfbyhFw7EFCRB0xTPYJptws9VczZq3Iwv
	 g++yROwJR0RgciyaYSFVh5cBPIfyHkDa+269L7EDpRtlfOQ6SBHLL5rLMisvUmZppQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796718553;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OCrHUCaz1QKVkKKSmhFoM28pDHtc4ZA5LViw1DxjNNI=;
	b=uo6bIrCu4jKDaXANa/aHjhOzHvUJQwpitPrMRp/oEpbCIgSyFVQ2YWyxCcJCRBVeRYa3
	 /q15S0ZfzPJHO09MzVaJWpgOxmSLiZF5vo5DLqGlrN8ZbXQEes0/veRHsUMmYxhYwuKN2
	 4kSKeaylp8bGTsL4iR1Zwj1jlfCZbKTnz4n6LPymChh94OsD07EjseCt0v6jqYLA8SM66
	 rz5GNKHhSMrh4HeIMqr003L8N6e9UgqFQiUbVNbGDA7wPU6Rj3CaPHkXdtEkkOB0St4mu
	 2Il9w0zk7C+u+JlKjm7LgJ74oQClEh5tQdmEAHG0VKSOVW7OjmXQ3b2kx+N664cNdyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA85A1F00A07;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718553;
	bh=OCrHUCaz1QKVkKKSmhFoM28pDHtc4ZA5LViw1DxjNNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YDdTQT8vuFvHjpwVI7QVLBYe3tyoDCrzYGCzjWwO1CL0jWbahKN4BQCLqg8UzYISy
	 bMnwq9bBJjZqT9aP3kv3zWHNw2PMtKUC+6/NK7l0vJ89+l4gUq+sUxyZzt8P1QNc+Y
	 hS7NqQ79QlGvx2Fmpf9dak+qOOvuiWdlDq+8d9PZzRblpFAqanOQLrGglGZ3GhxbGX
	 IcCRRIo0WKX4cYuyjISrsWphYnYvjt+QnoUZi0dp5qf9LW38y5nNiA+5wbEeApqR6Y
	 Gjv7qLubOIGGREyuMN0MP/zz9Oq4+AxHJWLel4CSOrHyOlTGJNt+dRDc1ivud1Qipt
	 eZLyg4dmbG4lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 352BA5120A;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 08 Dec 2026 09:29:03 +0100
Subject: [PATCH v2 3/4] ceph: tell the MDS when a closed file no longer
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
Message-Id: <20261208-ceph-drop-stale-wanted-v2-3-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796718549; l=4218;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=VOKPp4uLBaOXB2APA36X9OOfSyX1ICtmQcf2+PBy3jA=;
 b=384vjppERHITQeZ70AMPOp9gOnn4HLVyC/JUb6EOrLPofYhXG+5yuXFfU5TLUfqrefAHDNon7
 QGl7dnM1PVoBVa5VvyzBbWVqCEc14qUFs7UD0m+e/DPgKIjyQYxNzW4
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
index 2879f8d12c9f..8f863db9c4c9 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2211,6 +2211,25 @@ bool __ceph_should_report_size(struct ceph_inode_info *ci)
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
@@ -2460,6 +2479,15 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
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


