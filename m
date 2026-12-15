Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797331239;
	b=oP/F8Ulyfki9O18RAGzchMNw/EhKh2vM2lz5galBPthwV9OH0GoRFM+QEYkkGYfkyHVk
	 TOfZLz/kyr/cg0zZgFUDt7SZEPoWsfm4pLARmzkE4IblMg0xtaEdnTB0qHwUJE5ovgnK3
	 AHiwWOJ5EaWOOkTovGPSXDcObhF+pXMYJ3EBFzT9yU7WGAV6h6W6u53+BlSdysnJb5TvO
	 oEkeeJJ1Ww8R7s3toMtiFWRTsBguuwbNURZsy/6M9X0qS9dVFHd4vv+pf63AwFSmj7KCA
	 gcdDTds7Ry3382uka147vGwMDi5TkiaIWATOQYCrOg1uNPq4FHprtEwE5u3NNAjQXCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
	b=Be7QwvvLgNmRFalOMPUCdRIDNMqwA9QV+TjNLYYLd/qVrxZ4IEp1ryDi1gGlGxE4dQWw
	 LIEXxqqFvgfApjvFends4qbBHx2gi/ySS+Vae8x9KyehWzi8ayV+l7dc0nsAfvGAHPFBj
	 ZJDYUaRuD9IWNLV620SuzUSoZB1SFy0JKj55DZ+uXwL0lQ8DUI4XG2jQ2wRVWZ5SNOesS
	 1DcrYV2FY4pKSCtnh9bJQmnq2MszXUa1/aMEYKKMXBHe0Pw732tF/do0DgvLAKESECx5n
	 sk4wCjGh/r6Et/ZYztztfIGiK+vbLPZ4fufAjsVGq/8MsDOqGazmmXs51f84tVSzFIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Ztta/d7g";
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F290606A322
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 10:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F290606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ztta/d7g
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so543069a12.1
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 02:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331237; cv=none;
        d=google.com; s=arc-20260327;
        b=XdWC1do4ypX2iNnTtHLPhDc0zs8lCv9ENBx6mE1yi4Xso/kAbr/zUnOyI9UHnknOza
         hrrR9lj521ch+Ug9yQi8k/EZzQkUPKeLymWurelwNzzO3bFjERL+w7U8A9Mu4CF5VzBM
         3Q99RXIO1gYeKABHfxOOl+yWCi6QhUbvIMTPiUXDTPPZNQR8WuqWMO6MVNpT4090VD2X
         5tgoTyTx0q1M9avK507TXUhAcwnAPqefs4yOrGs4QCsK4bTZWqAS6hAkg8t57JKGzNCc
         iPxOM+vFF/DoKQdTjc0EWd+YE1TguxE/mF+fcQ2tqy2lX/XQbiBIBEQ/by3Qfl8lR15W
         Idvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        fh=wV4592aAC6tJljPieAsQ4qT5vjQETGoxKRI9MRYQyrM=;
        b=O/9nVHMDUCbJevZ3hXHMp5fFUrRCG2Pfj3Nr9HQSKk5HyD4XGVRznZ7qvMlnUW9iFx
         dUJdTN71zjlGMtBgKeg8atTb3EYgZp/4CSPhV3jAErggGAaN0tbg6cIBkmdOPm7XEskh
         4+wv/YYckuiLfOJpF4gSr9OD5qeZp83S8Awbm1J5umf7IjQz/YStJVIvmanonoUEfrQF
         5xNj+v4g5b3hQ5j0nCtMZ/bpEcxD+ZW8ZGhBBhbnsQWNVYSTeW3ppTqPUQF27bXy96mO
         v4No2Omh2zwT836qX8+H2Zt/inf6ofWVLUDnWTTs02VmJUzvamgXjyWSSey2hXQgHBst
         QiMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797331237; x=1797936037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=Ztta/d7gqyv4fkPdbH2lAQpFaSgwvJrfb2RYzaqigR7ZSX2zfQ1agsGbnZs6DnS2Ld
         IrlHHZtph0pRzUTlss/l+prvCgUaisQv4HovAC/CQG9VjlT34NOYdCamAlE6ElzsSR58
         dY6qrT/LG3XkAh9JH03jR/hazK2yqc1GbMU1m1tD0mbbmMKNRUMMrzWGcrzOakR6Ni7z
         8nTNot7XflBjpYFq1JMKdDFVViSdo5bJ6yLeFklpa9XDBKSTxQEHkKmsaw0nZWOYaVP1
         2W388ZvbF/dm4YOZLh6ac3IKTbidyuRqyIXeGM0E2lHotfRR6UAEXgnLRF5iNEEYBe3i
         zKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331237; x=1797936037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=wgYPhFzlfIYAi4WFtmb2W+MaCALgn26dyGLJUxBKghq/DIGZG+Bld4ve01XcAU1DGb
         6TgOa4slIRi9Bb6vvGTJBvzdW8B03ByrbRbPa7g7x5rZOP5fauRVGZPHiz1QBkcssPIE
         XVSmu9yKmA+v28+B5x8gZhvDaC0zebdCiPktAgWrZFaL+eCb7j0aWLeoRDkjeLOcNiL3
         vwRKEOSVdaAXr2RJznjuxyPKWmu+3UWcAOiZvUrvkA1lLL6iLP8ZxdITbAS2ijdOrrrb
         BCbbm8VGH5ajFTTi1neBcpm+wOWYobcD2I1TBjhE7UQn070Zee6bgDoUbgqDu9CS+Lyh
         o28Q==
X-Forwarded-Encrypted: i=1; AL+hErEBwjQlypWfH99hnQyWBiVsBocEwka5QUKWDf8KK9S1K4bOwunOqjre2oMb+fiEGd7dXsV1t+BuyEh8@vger.kernel.org
X-Gm-Message-State: AB4q+uE1w0rYZRkdFWEG6lN0SSChNrp+PNBCXUzbjdwEEr62EeMdP+2y
	R+o6B3Y0/rCwfTWmoHjqOKh17evkKUbpn4yRbZc45LKhUFrYRMB+OgofaMnrpD2wB+Zu+YBQpkb
	dI5C93GUN1P1WAgS920wDd/C7rr0/p0epm1HNtsOrWA==
X-Gm-Gg: AZFdTZeLFL3bfJ1WYZzQ8YbUKGxaFHl7+tPT9EMbKgbia7bZHthXsse8EaZkMY4tYpy
	ZotLW97gq+ZvnZxESjdiokklLFWNRCtz9Q56skHhMqHQzzT2XyQMT7tj6kOh6FdghzONyZ70je5
	McrLOILRMsEoxtkTz8CEEviotA42u8P6QhqvwZSmSqwl53HD8ZsSIQr53IjprrQsRX32slsuUZK
	Y9iJaiuavFYgism6ipM94a58ZfQrDWwc2yKDOY7oO8r9DWp/yoVDIrESIcIBADlW1FVs9dKhOmL
	mlRJpnkUcKZDop6g82HywD8TzbNwr6bV1MQr3MFbIiiDphyLiH1wXqgV5ZRxmhslMS8SjBj/qOd
	WmCmx39SbOVRvq1ZUyOtOL/9khEg+os1405eLJB6YWMdrXBf8b5ggnHFhq5MSysJl1viVyFZzwB
	Qf1zpf3/HpN2zbL+Rv0n/w+Pl+0psU/Tqno0dF0aplOPbMdgNuDlBDfQXjvwdD1u+bO8Nd
X-Received: by 2002:a05:6402:1d53:b0:6c4:a908:5c4 with SMTP id
 4fb4d7f45d1cf-6c4a9080f4emr4327066a12.38.1797331236713; Tue, 15 Dec 2026
 02:40:36 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Tue, 15 Dec 2026 11:40:08 +0100
X-Gm-Features: Aa3M54ocFDFt10FZUcY0anY74vatMp_PG7Mg6n3js2PQ863y1K-T2SIGmbNup8M
Message-ID: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
Subject: [REGRESSION] block: lseek()+read() on one block device is serialized
 across processes since c0e473a0d226
To: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>
Cc: linux-block@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), several processes doing lseek() followed by a buffered
read() on the same block device no longer run in parallel. On a device
with noticeable read latency, N such processes each take about N times
as long as one. The commit was backported to 6.1.y (311427c9384d, in
v6.1.159), 6.6.y and 6.12.y, so it is now showing up on distribution
kernels. It was reported by Th=C3=A9ophile Bastian on the ceph-users list,
with random reads on an RBD device backed by a slow HDD cluster [1].

#regzbot introduced: c0e473a0d226

Cause, as far as I can tell
---------------------------

blkdev_read_iter() now does

        inode_lock_shared(bd_inode);
        ret =3D filemap_read(iocb, to, ret);
        inode_unlock_shared(bd_inode);

so i_rwsem is held shared for the whole buffered read, including the
wait for the I/O. blkdev_llseek() has always taken the same lock
exclusive:

        inode_lock(bd_inode);
        retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
        inode_unlock(bd_inode);

With several processes doing lseek()+read() on the same bdev, every
lseek() queues as a writer behind the read in flight, and the next
readers queue behind the waiting writers. In practice exactly one read
is in flight at any time.

Stack samples taken on 6.1.187 while 4 dd processes run (3 samples, 4
tasks each) always show three tasks in

        blkdev_llseek+0x2f/0x60
        ksys_lseek+0x69/0xb0
        do_syscall_64+0x5d/0xb0

and one in

        folio_wait_bit_common+0x13d/0x350
        filemap_get_pages+0x60a/0x630
        filemap_read+0xdb/0x340
        blkdev_read_iter+0xf0/0x190
        vfs_read+0x23f/0x310
        ksys_read+0x6b/0xf0

Reproducer (no special hardware, dm-delay over a sparse loop file)
-------------------------------------------------------------------

        truncate -s 2400M /tmp/loop.img
        L=3D$(losetup -f --show /tmp/loop.img)
        dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 10=
0"
        D=3D/dev/mapper/slow

        loop() {
                RANDOM=3D$1
                for _ in $(seq 20); do
                        dd if=3D$D bs=3D100k skip=3D$((RANDOM % 22500)) cou=
nt=3D1 \
                                $DDFLAGS of=3D/dev/null 2>/dev/null
                done
        }

        time loop 1
        time (for i in 1 2 3 4; do loop $i & done; wait)
        DDFLAGS=3Diflag=3Ddirect; time (for i in 1 2 3 4; do loop $i & done=
; wait)

Results (wall time of each loop of 20 reads, 100 ms delay per read):

        kernel                      1 loop   4 loops     4 loops, O_DIRECT
        6.1.158 (Debian 6.1.0-41)   2.1 s    2.1 s       -
        6.1.187 (Debian 6.1.0-53)   2.1 s    7.6-8.2 s   2.2 s
        6.1.194 (Debian 6.1.0-58)   2.1 s    7.6-8.2 s   -
        6.18.3                      2.1 s    7.4-7.8 s   2.1 s
        7.4-rc7                     2.1 s    8.3 s       2.1 s

Replacing lseek()+read() with pread() makes the 4 processes parallel
again (2.1 s each on 6.1.187), with the file descriptor kept open or
not. The same slowdown is seen on an rbd device, and the processes are
parallel again when each one uses its own mapping of the same image,
i.e. its own bdev inode.

v7.4-rc7 (741be8d29b7e) behaves the same: 2.1 s for one process, 8.3 s
per process with four, 17.3 s with eight.

Tested change
-------------

blkdev_llseek() only passes the device size to fixed_size_llseek().
i_size_read() is safe without i_rwsem, the size of a block device is
updated under bd_size_lock rather than i_rwsem, and
generic_file_llseek_size() does its own f_lock handling for SEEK_CUR.
The lock looks like a leftover from the time block_llseek() open coded
the f_pos update under i_mutex (before v3.11).

With the lock removed (diff below, against 741be8d29b7e), time per
process, before -> after:

                    1 process      4 processes     8 processes
        v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
        v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked with the change applied:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of v7.4-rc7: no warning, no lockdep or KASAN report.
- The diff applies as is to linux-6.1.y, 6.6.y, 6.12.y and 6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

I am not a block layer developer and cannot tell whether anything else
relies on that lock, so please take the diff as a tested suggestion
rather than a patch submission. If it is the right fix I will gladly
send it properly with a Signed-off-by, and I am happy to test any other
fix instead.

For transparency: the root cause analysis, the reproducer and the diff
were prepared with the help of an AI coding assistant (Claude Code); the
measurements were taken on lab machines, mostly KVM guests.

Thanks,
Fr=C3=A9d=C3=A9ric Nass

Ceph Solutions Architect,
Ceph Ambassador France,
Ceph Foundation

[1] https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27=
UQPQ7KREREY6OZUHWADOLIGFX/

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops =3D=
 {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
        struct inode *bd_inode =3D bdev_file_inode(file);
-       loff_t retval;

-       inode_lock(bd_inode);
-       retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
-       inode_unlock(bd_inode);
-       return retval;
+       return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode=
));
 }

 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,
