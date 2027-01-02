Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798852006;
	b=NpbOSIWNda1iluToVJ7e2IpMc3Ldrp5jW1MObECm2R4xNp6PdJ3EIkWd+37Ti/tfaKF3
	 LqgpJYW36IoNDbEGX84DXamuL6x/T47Oz22oMmVRYhjq99UjnWWkm4YrsG7R29qw/Zp//
	 VDhoJOxZAHpCIpe41CcgWI9rxTD/qHeyzVNl68mbZP59KmsI1ZPLyB22MMTYnt3gFRAGN
	 yho5THFm+saA6QTrwSRJJn2h3o5F9bmMfVBcCx0YzzqTlkjRP1dV/DtYyGeo4PJ7/Wr06
	 F57R+H/os3W4UD+NNWCK1fGEoXfrci8qCCbJrUj2n4ag8rmsGBz/hO6MBo8Bg82Xafg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852006;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDpeZMwKa45q/5p5B3p+LP4IKjQ42sYRNUUzDzvGXwc=;
	b=ABxZbAt75oVgYIWXs0FTuPcL21uqu1bv0AyVa9tSuQKQwOFJ0Ao18JIWONeHq27JStv5
	 oS87BGR8iHcSInw4PcGNkexkjmfP1Ne6ejA4BmYq+8yVqNPDj98OQ6dOYXEV/9QoGQ3r4
	 e/ccOk7lBBYTNXvbaCLKAWPSkAa0wnTNaOqnhRGobPsU1XZdLVdMd59xU4uT79UA+anKI
	 G5GkoGGebe2RVoqoBSXuQHJdkrfvNkfN46d7jYvPXET0EBqEqtNynLIQr1gYZt5Hs3HkV
	 3Mfa9pgB45cEARAevzcZg/WhmU2QgNcATCkuBMxX8loClFZ8HpRAQsPhqB3AblPrtfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkhBX6er;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092C8606A31F;
	Sat,  2 Jan 2027 01:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkhBX6er
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798852005;
	b=J08IA+XmkFL/2KjXCsnvaS6tP8bQ/yxwPdveN6PDPBI9nWuKIazrqxG1qUp8zIwfY5I2
	 2EIC8f/pVgxKkZg8Mt7at7JeI3AMxfpM3zVsAlUEBVcd3lg4W+asToXtMfRTzKIsNzmgw
	 51wt6H1MV9Hkt/cqnrg5yOwgSxMiAYM9pUjYBIt7sm/Qon8YJGb6xHTjFGE+T4dFbzmdb
	 05YawSJzbUKnw5rnrpAmOmFjLb3W6ro3BoVgKYqB8qXH4jzW09O0ExyZHPQi3HUkd3fLu
	 OylmzBrKCG8h6VxGU2o5lW/Y8GMcCnA2rKuxca8T7r4aB/EzngiGgXxfIM+FlwzmhhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798852005;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDpeZMwKa45q/5p5B3p+LP4IKjQ42sYRNUUzDzvGXwc=;
	b=fgonIzGJr1yceNR7p11XfImHEypzc0zvWdjBnN8miZPpvjEpYclywPaS4N7eLcpdjlie
	 rPWVkKgAdv7c+bFwriBKH4dbQBdQ1SsYuYHA9r9YmfUpe4zhxrvDN6Og2nieGxG03wBHr
	 HMP4CcAygF67fyK1IogDSDCvj6ASVzMDI6BcAPNEolP1du+SKtp52RG3ZlTlzfTR/aZdy
	 u4U+QYRRO0Thgy5VI1NYDuPRVTygVDgHAlwsbsnxUm/WxUBwkV+RAYk6l1pdVeSRut3Fh
	 4y8UpoHkqo9f9KXU6TpmsRJzdGBvxyoZrW4R8KfgMzOSeHnExP8CJVqrgFlHyKixlSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A8581F000CA;
	Sat,  2 Jan 2027 01:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798852005;
	bh=QDpeZMwKa45q/5p5B3p+LP4IKjQ42sYRNUUzDzvGXwc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MkhBX6erO8YKAzMFY5IXBf1n5PpaGvuLf+MfAvuhg6XKUHvjJosZnx664REmNpzME
	 D4qwc/fg1u1ncwyLNaYfZ2RyYkGFM+MvNprsFkiZueC9qw4ExiZ5T7GhMwelytlewq
	 OQciwwDyC04XiVi55f0zML7WY4t2XfDQqrz0plK2h0ylI0kpVzgUFx2SWkDlt/b83E
	 7FLTnU8BaeXfBexyBQFs/7HoktLiQkvfQWf7RknKIs3eBQNvW1H4wXvKJEH01Q6NAx
	 WlUvF8DhfHAgWtoIKIL7hYA1ykkT2yPRo1noyxDQ7h0PFMpupu6Q5hovbXiR1MXOyI
	 NAZFznahsk5jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F313593BF;
	Sat,  2 Jan 2027 01:06:44 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 02:06:38 +0100
Subject: [PATCH] ceph: don't decrypt a sync read that found no object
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
Message-Id: <20270102-ceph-fscrypt-sync-read-enoent-v1-1-652d87bf2c8f@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBAF0KuQWTtJ26RivIpxUYaP1EVpOpVIC
 He36vJt3k6KEqF07XYqWKPGJTXYU0cyh/QAx7GZnHG9scaxIM88qZQtV9YtCReEkZEWpMre4zJ
 4K33wZ2pHLpji+/ff7n/ra3hC6jel4/gAMHr7F4EAAAA=
X-Change-ID: 20270102-ceph-fscrypt-sync-read-enoent-55e8b51c7a56
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798852002; l=3098;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=cFPgT2a5IOvlLWmSaOy9aiXuxGwwuirod5WaViPBog0=;
 b=9oyBBpbdmJJ5okpe5gk9kdixaNfhI/EyW4cRaRkZruLmiyQ/xaCu1AeiRgBN4kX5pN680n/5+
 kg1SqQNvOPjAheETme8uc4lq58jQozjaW5TdFDtuJuFQKAq6B/Vma38
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__ceph_sync_read() of an encrypted inode allocates the extent map of the
sparse read with kmalloc() and sets sparse_ext_cnt to the number of
entries allocated; the reply then fills in both.  If the object does not
exist, the OSD returns -ENOENT and no map.  The error is turned into a
read of 0 bytes, but the pages still go to
ceph_fscrypt_decrypt_extents(), with the uninitialised map.

With init_on_alloc the entry is zero and nothing happens.  Without it the
offset and length are whatever was in the slab: mostly the read fails
with -EIO ("bad encrypted sparse extent"), and if both look aligned,
pages far outside of the page array are decrypted:

  Oops: general protection fault, probably for non-canonical address
  RIP: 0010:aes_xts_decrypt_aesni_avx+0x71/0x380
   fscrypt_decrypt_block_inplace+0x38/0x50
   ceph_fscrypt_decrypt_pages+0x8d/0xe0 [ceph]
   ceph_fscrypt_decrypt_extents+0x179/0x2a0 [ceph]
   __ceph_sync_read+0x764/0x930 [ceph]
   fill_fscrypt_truncate.constprop.0+0x20a/0x540 [ceph]
   __ceph_setattr+0x4bb/0x1130 [ceph]

The decryption used to be skipped unless ret > 0.  The commit below
dropped that check when it made errors bail out earlier, but a missing
object gets here with ret == 0.  Only decrypt if there is data, as before.

Tested on testing with a script that, in a directory of a
test_dummy_encryption mount, truncates a sparse file to a size within a
hole and then reads that hole and the data before it with sync reads,
while a second mount has the file open for writing.  One run of 25 s each,
init_on_alloc=0:

                       without this patch       with it
  release kernel
    truncates failed   5094 of 5094 (EIO)       0 of 2256
    reads failed       10188 of 20376 (EIO)     0 of 9024
  KASAN kernel         use-after-free in        0 of 141 truncates,
                       decrypt_pages(), Oops    0 of 564 reads failed

fsx in such a directory fails with -EIO in a truncate without this patch
and completes its 3000 operations with it.

Fixes: 9abee475803f ("ceph: improve error handling and short/overflow-read logic in __ceph_sync_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
A sync read of an encrypted file decrypts with an uninitialised extent map
if the object does not exist.  That mostly fails with -EIO, and sometimes
crashes the kernel.
---
 fs/ceph/file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 09993acee60a..1e26f2422c58 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1289,7 +1289,8 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 			break;
 		}
 
-		if (IS_ENCRYPTED(inode)) {
+		/* on -ENOENT the extent map was never filled in */
+		if (IS_ENCRYPTED(inode) && ret > 0) {
 			int fret;
 
 			fret = ceph_fscrypt_decrypt_extents(inode, pages,

---
base-commit: 5f079b892c317c89c2dbc0d0135e55b33d11a9dc
change-id: 20270102-ceph-fscrypt-sync-read-enoent-55e8b51c7a56

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


