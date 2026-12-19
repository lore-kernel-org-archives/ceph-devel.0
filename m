Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666850;
	b=xfdO1A8fZBy46p/1rgeP+1ylkBkS3b4CCeViOv0/APUJwFoLHmx+6LNaMv6F0+OokRGm
	 xQ+3iOVGlaYrxr1bxG+OPbBRDGg8Z4eSPg0DLvfphK+SazDWnGpDKHkTo5esk6zz7Z6rI
	 WgH6oDeSR70H8klmpMWFhRE9tyg6F0FIY9P1xuWbjhtvSk8F7Nku6uVpcQBdDmgDcXSCD
	 m1UoY/RF/q4VYYdD1jZEjBxBbi9mWabUcHNmkrZ7HzNT8W55CaHekmZ7I/Myy4RE9ZKQs
	 Qf6CW40xHWNUKoERNMJVTTNzcfPK7i7sEgD7ExAUQLVqjupynBYwivREo2iEvSwqNFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3lFCvwkOb4Yf1iQi+EipOFAiC2Q1CpgrQ0PERuIARaY=;
	b=QeXZOdI/zmoN2rklTjrWHLr6rf/fExN+yuEPeGyS2ohjHu7Sw8ILpnqsz4RTpXd/hDgp
	 jIZ8kv01oQuF88yIERzm7WiMLLHSQTiipWp9AHoM1wbAB0Sn44ouEUk2AboZlEB4DC2Y2
	 lyMl/Ht66bPqtGQLXzJbj2Nt8wz5JecO6TdrLvzllS6Uu5IsGjnQhIacpd0+AI8vwxY58
	 Uhn//pqBmvYMhNszBf1ySJBhpKX3RnPfXPK6Z7nTpkhy9jzgzywUbmFactRLvNOLwFVKS
	 CZhVD0YGcnjYlS7ImAWb2f9AinmtfV+A6mzig0FGqHyZKWcDieZrZ2nIT/6Qe5PKfkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luuwKVwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3855606A33C;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luuwKVwe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797666850;
	b=qkDvGxqqWJwZu3PYE0YijzNX/pw1YU5/RF2e4GSpk8tUuOX40X2gafQMsc/yYsL0x4DN
	 6oqIbZpaceNp1Q5jQAzZaRBHMuubIHJChEO6PtIUgA1lek47fLp4/kkAK/Beri2Uq4xIT
	 l3DhPRaIk4WAqo1gI88Ng7aawWJqaUDAMtnFKBTf3BAM1hBVsgFMz53Q39lFy0wvLl5EV
	 PzVoI2JdvL3KbmCGIml3IyzAbyYG3Jjm+puForWwuOf13dttYQICl18TaALx+WircHPS1
	 DXfuz7unTm9PU3touS3GDAPG7lpDXrF8xkyfFGeI3A75qxQ+YYyxJrMHPyLBNDaTjxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797666850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3lFCvwkOb4Yf1iQi+EipOFAiC2Q1CpgrQ0PERuIARaY=;
	b=XDitcwPdyf//nW/2RmiSAJadUHHJY/KbA2eKZgKrMR/11cMCNcZnfPFuuh/JHuxQ05fp
	 V960nCMahtrjYmQco4aBEaKu4gHXG+AXLnC1h9NFAGkPwKsqCUSvDXQ9dv//SJQRyaEaB
	 hStniupolYZfSzyQCTXikUQGktrXr7f1Nlv1U9q7oNFeIeCcC+sPVrdfEFq5CUrkzI5Lw
	 8ofKqxSTPWoX9IRc8FqaXK3nR3x+yDBe+PJqTMG692ybXdVGeYfWrS+c8G+tUw883LCdc
	 +nR8w4N9fvvs2hUBzb+hCHWKhvHawNYrLQ9b+TWamJT9PtGFn9iqfAZMnFcUo7aI9qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F3D31F000DB;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666850;
	bh=3lFCvwkOb4Yf1iQi+EipOFAiC2Q1CpgrQ0PERuIARaY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=luuwKVweZzNfkEzPJsp0nA1QnhpnQqQMunn2qEvTT4c4Kdeg16H5U5PSocasJD7Hy
	 mycjRDHDOiH2WpwKFwPgwgpgXY0F+sweQHqs0qNRNOOqECKfMQyjEWs0UVLQ3Mozu8
	 U1RSJrxujOYsNaBJMXl/jMpQTyMnyRJb/s+TqZ5QqlCv7ikB0E47tn6Rz5AjOqBG2E
	 5lQTJG2VeWFC/AyHr+eeR6K2ybuLASqrWHlqCn3j30CjjLDJsyWjsjUigrl1Wuoyl7
	 NuBb02VOUVcrcb+lY3eD2VFNH7afJwRjVeaUv/i5/MTf50+cPzobAE0LzByXm1bIOe
	 78ANgmRESwxxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD9BB55747;
	Sat, 19 Dec 2026 07:54:09 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 08:53:56 +0100
Subject: [PATCH 1/4] ceph: don't lose the writeback error in fsync()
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
Message-Id: <20261219-ceph-writeback-fixes-v1-1-8acecdbadf26@clyso.com>
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797666847; l=3346;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=LD4S+PbcnQjJePm6JidomLLNlPjecdAZv/hWyOwcbjo=;
 b=enA4KK6KxVQkahwr706OWEAVssFlIJUmFqkYw67Suv2K0Lc0XLZPluVYSEf9zipnCcCVr/W6K
 UPvrm3qLXQTD+YeiySR4iZYMw4YUioJvv2Om5906xgQFxVYrssQC1tM
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

file_write_and_wait_range() reports a writeback error and advances the
file's errseq cursor past it.  ceph_fsync() then stores the result of
ceph_wait_on_async_create() over it, so unless fsync() was asked for
datasync, a failed writeback is reported as success: the error has
been consumed and the file_check_and_advance_wb_err() at the end finds
nothing.

The same happens later in the function: a signal in the wait for the
cap flush stores -ERESTARTSYS over the writeback error, and the
restarted fsync() returns 0.

Report a writeback error over any other error: the one of
file_write_and_wait_range() if there is one, otherwise the one that
file_check_and_advance_wb_err() finds at the end, which may come from
a writeback that failed while fsync() waited.

Tested on a vstart cluster (testing on a KASAN kernel, this patch on
KASAN and release kernels): write a page into each of two files, set a
quota of 1 byte on the data pool, mount option abort_on_full so the
writeback fails with -ENOSPC:

                   fsync()   fdatasync()   signal 1   signal 2
  testing          0         -ENOSPC       0          -ENOSPC
  with this patch  -ENOSPC   -ENOSPC       -ENOSPC    -ENOSPC

signal 1 and 2: fsync() of a chmod()ed file waits for the cap flush,
the MDS being stopped, and gets a signal there; the MDS is resumed and
fsync() restarted.  In 1 the file is dirty, in 2 it is clean and is
written to through another fd while fsync() waits, and that writeback
fails before the signal.

Fixes: f4b97866223b ("ceph: track and report error of async metadata operation")
Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..08c885419e42 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2695,19 +2695,27 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	u64 flush_tid;
-	int ret, err;
+	int ret, err, wb_err;
 	int dirty;
 
 	doutc(cl, "%p %llx.%llx%s\n", inode, ceph_vinop(inode),
 	      datasync ? " datasync" : "");
 
-	ret = file_write_and_wait_range(file, start, end);
+	/*
+	 * A writeback error is consumed when it is returned: report it
+	 * over any other error, or a restart after a signal returns 0.
+	 */
+	wb_err = file_write_and_wait_range(file, start, end);
+	ret = wb_err;
 	if (datasync)
 		goto out;
 
-	ret = ceph_wait_on_async_create(inode);
-	if (ret)
+	err = ceph_wait_on_async_create(inode);
+	if (err) {
+		if (!ret)
+			ret = err;
 		goto out;
+	}
 
 	dirty = try_flush_caps(inode, &flush_tid);
 	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));
@@ -2724,11 +2732,11 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 					caps_are_flushed(inode, flush_tid));
 	}
 
-	if (err < 0)
+	if (err < 0 && !ret)
 		ret = err;
 
 	err = file_check_and_advance_wb_err(file);
-	if (err < 0)
+	if (err < 0 && !wb_err)
 		ret = err;
 out:
 	doutc(cl, "%p %llx.%llx%s result=%d\n", inode, ceph_vinop(inode),

-- 
2.53.0


