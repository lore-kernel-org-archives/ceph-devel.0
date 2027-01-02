Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864629;
	b=C2T/sQ4CwdMi5Od0uR4EHP0RixOg8MOp1BMjPXIKCTTqAWACjbV4vS+SYZYPlJPXAxYv
	 gh7uDhCsblxhS14UzluKG5b1CM9Tfq3fItomurEuP1Em4FWWThm21T0TVq4ZqfnnWNzc2
	 0MmIxl/RXwLJ/j6cC6MfJI5jocxGQsozhynlw3If/zxV49/zbDaEoXIar3We7Hp8cP4NV
	 iaPN9EPY2FHRdJabWyn4uyD+daP/QWAaNhgN5U17DxVVHuygKmcfk0704M4j1NI4vMV9a
	 kwJGuWLft6RiQDIe2NDtTDyvvjjiPS2FF0bDd9Hy7/P1WfvaqSlPlgIn4erzj5sb1uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864629;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z6VX8TBOcWxCSOFhqCHFAW3f3tQR+BRxJTEz3XKycbw=;
	b=ITSd3TJ+Hoku6R6apCLoRIhAdd0uLDjFxbhTTThB9lLdqVR50jRSgJLrdYg6eq53I/4h
	 xb8P0QltZmfKvGnlLjscWc77zhmDxvC1IFQ5SpK8/3dTcgcsifTOdAwqRYi3qaTh+3/Fd
	 hlpx6GIqOtPTFHavh+usJzwRU8dxCiCkKAEQBibvY9ocgqe96OyR5QUnRzKAoHSkeO/zA
	 +wMcVBkHOrmgfLBRlWERJEyGjCCguWe2u0mnex5QZRp9Nf+7kFbqFH095FTGOP9Z0M+X4
	 ozHp3pGTwzyXEJgMUXd3fMeLgr8glZ1VLsAceYvHYZHXgboK5JaMbbgTmNPWMk7+/Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im8dLr0Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C68606A68E;
	Sat,  2 Jan 2027 04:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im8dLr0Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864629;
	b=wfnBVVGeVcIfyloPijU9vklVHh0MBd24qByIGLMLNQOEo0TLJnjts1pRwIP7xAMwaMXV
	 UTgGy2tNhTJD0WQArhMssLs4XGjMaNqQF+qG9YUt/g3PezcJSpjGvGKm/0eGj9RjN7yad
	 KcSgDMNkv6Xj4YbSIYCjjgyo5MS22E7HbuD/lrQpa78qWB6XDLavFNBAP5cGiLWjHPrde
	 9Ol8viPTfThnhRmuYaHzU/xvS2H1xNmrtQWIY2nJJPKL/RZqtTcfrwbdid4FUTc8T/qkF
	 6duXnOBjmIs367yH/hZLLzB9YsQqcI5SHCVXszrAUHt/4GhzJKqd8eDkwu7Nw+zDHCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864629;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z6VX8TBOcWxCSOFhqCHFAW3f3tQR+BRxJTEz3XKycbw=;
	b=Uv6TkeUQwJ4qrZHP9j+m7ztDNimUA9oIEOVX9FY5RAQHfNr8kgjyHNhZAqN0V7xPSMN7
	 xmJsWfEdKmLrvjv0MVdf0He2oLWriMkINl/R5t8YT7NGfz/8B5O4i7bY6Dm+Pc+eox06C
	 k94Z7aXVSa5Qpo7p7B8L99qVLAbuFykqaSd+k4gmi8mqJcFMEa/guVYFxKOScNbYbI35N
	 EQbRNBgfx2cbOLAGDzfss34LLhvtm+8vV3xi1ueC61TKM90NMIICapfVSab7wOchGd4Rb
	 dvcL3BQMa8tcvy3zX1XiAH8FHG0tgL9+AHqWTduhl98oZeaH0XLHMoSOw2D6BQHdysg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 145F41F000D0;
	Sat,  2 Jan 2027 04:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864629;
	bh=z6VX8TBOcWxCSOFhqCHFAW3f3tQR+BRxJTEz3XKycbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=im8dLr0Zskko/KXLtnU5qs8Qo4iAc9c0XQPdUhOCWeceRcKp7hAUnx7/orwNi+VEY
	 MLQJ5DDobuS3pVH1PbEFnuSqG8ypovLARNLqOybIgo5DVPGQgf1ThNM++cym3gLzZp
	 mQdNaVkU1r+Pw5fDHcF4eKZdPdY3ab2gjMDIKJSHxPDK57Zof/8bvAckzkD6hZ36SZ
	 aTtAMc4Nmxi2jUBef3PVxF2FWfa3qGtZvPSX3UwS6F/fvmIZ/qhNH9DDZ3k3aWQ6GL
	 4Wtr2kA2UaduI2qcWWN1wf7INNGukH8Ay/9s2TyQ+GFfZUKKkRD45yJV+R79J+27pr
	 kUL9TNlQCUzbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9568E5945B;
	Sat,  2 Jan 2027 04:37:08 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 05:37:01 +0100
Subject: [PATCH v2 2/2] ceph: don't treat every LSM as one that uses
 security xattrs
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
Message-Id: <20270102-ceph-security-xattr-wanted-v2-2-6c0a568374c3@clyso.com>
References: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
In-Reply-To: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
To: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Casey Schaufler <casey@schaufler-ca.com>, Ilya Dryomov <idryomov@gmail.com>, 
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 selinux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, Zhipeng Li <qiuxinyidian@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864626; l=3814;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ISabtiGpnwxd7FTHpqQzZ0j0GqW+Lk2lXRW1BmOB8xI=;
 b=uBgFoq5klN1NCndcwstLp5LUvpThPHx23EqjCyF2qcO74Gr2GDcxNNM1xO+iTynQfU1JEWIat
 X+yEiwlzFWACEknjeTc7SxFUOX7MDLMzy+aBAJ00bvoV2dYbcRd0jgH
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_security_xattr_wanted() and ceph_security_xattr_deadlock() take a
set inode->i_security as "the LSM reads a security xattr of the inode in
d_instantiate()". Only SELinux and Smack do that, but i_security is set
as soon as any enabled LSM asks for an inode blob, and Landlock, the BPF
LSM and IMA/EVM do so as well.

With SELinux and Smack off, readdir therefore does not link a new inode
to its dentry ("security xattr deadlock"), and the inode and its caps are
dropped again. "ls -l" then has to look up every file and get its
attributes from the MDS in separate requests. If another client has just
written the files, those requests can also wait for the MDS journal, up
to 5 seconds each on an MDS that does not flush it for them.

Ask the LSM framework with security_d_instantiate_xattr() instead.
Nothing changes when SELinux or Smack is enabled.

Number of the 300 new dentries that readdir skips, by enabled LSM (the
kernel has IMA and EVM built in, they are enabled in every row):

  lsm=                                     without   with
  selinux                                  300       300
  smack                                    300       300
  landlock                                 300       0
  bpf                                      300       0
  lockdown,yama,integrity,landlock,bpf     300       0
  capability                               300       0

ls -lta (cold cache) of 1200 files of 4k, 3 seconds after another client
created them, on a cluster of ceph main (764a27d2e60b), whose MDS flushes
the journal for such requests. Release kernel, SELinux and Smack off,
Landlock on, 6 runs each:

                     without              with
  MDS requests       2768 - 3043          1323 - 1975
  seconds, median    1.91 (1.83 - 2.73)   1.44 (1.22 - 2.23)

With SELinux in enforcing mode, a confined domain that may read only one
of two file types got exactly the right 150 of 300 files, and EACCES for
the others, with and without this patch. That was checked after readdir
with a cold cache and after another client had changed the labels. With
Smack, all 300 labels set by another client were read back right (its
CIPSO labels on kernel sockets, which break libceph mounts, were stubbed
out for the test).

xfstests (419 generic and ceph tests, of which 284 don't run on ceph) on
a KASAN and lockdep kernel, Landlock on, this series together with fixes
for writeback that are posted separately: the same results as without
them, except that generic/029 and generic/732 failed once each with
"umount: target is busy". Repeating 12 such tests 720 times gave that
error once with the patches and twice without.

Fixes: 315f24088048 ("ceph: fix security xattr deadlock")
Reported-by: Zhipeng Li <qiuxinyidian@gmail.com>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/xattr.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
index 39634c777c4e..c38110a4bb67 100644
--- a/fs/ceph/xattr.c
+++ b/fs/ceph/xattr.c
@@ -1381,16 +1381,22 @@ static const struct xattr_handler ceph_other_xattr_handler = {
 };
 
 #ifdef CONFIG_SECURITY
+/*
+ * A set i_security does not mean that an LSM reads an xattr of the inode in
+ * d_instantiate(): Landlock, for example, attaches a blob to every inode
+ * without using any xattr.
+ */
 bool ceph_security_xattr_wanted(struct inode *in)
 {
-	return in->i_security != NULL;
+	return in->i_security && security_d_instantiate_xattr();
 }
 
 bool ceph_security_xattr_deadlock(struct inode *in)
 {
 	struct ceph_inode_info *ci;
 	bool ret;
-	if (!in->i_security)
+
+	if (!ceph_security_xattr_wanted(in))
 		return false;
 	ci = ceph_inode(in);
 	spin_lock(&ci->i_ceph_lock);

-- 
2.53.0


