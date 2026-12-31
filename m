Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705243;
	b=AvWWfNVAN2oVaas3AqVf1ud2gIRwwXxyo8OEIXVKJsP33f+JQnOw/Geo3onylPj+Hx3a
	 IUWUjY9vJWK3+UYtoQAz1G37i1YM22UxvhPs+fNCv1mNeoU8tfd8LQVzMBUSyG7ObTwYA
	 Ueud3KCnyWDJGkbtkIiYmlSmiM5t8UVJC+bo26Q+xuRlfo8r0OgdQHpiJVTPoSHAb5D3r
	 wcK9JKVQ3/x/46seu17DztV0Cur5se3pLaz6OD8MzxAKabqwm6IUBMVSKNZsMgNDo7hsh
	 L8pbGe6j+fMoCJFfmlUxVsv+Mgi43aoChmwW8tOmuYtqvHCDXk0YCDd/Ob5+HqpfrWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705243;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=x56FKqIaZwj9aKMpuA/Bxx8T5jolHEYWcmYisjQtOSw=;
	b=NhU7/FQ6wCIed1+eXZOr2xSKG/d3yAmRT318RpCn4ZuXYvjGqKnIBrb0yJg/Xw2I2/Xl
	 aXnPDZCAR1xuKTVhzhpcZ29IHCY3RAqKZFquaTQXpnGOp6gEgxFtTn6+wZnmIM9SZJhHd
	 Zd6cHB7o461K7F/Uip2j0fKh8voLpV6cwK6yJXP7YaEmbC7IlzJuYgGVqbIqTwfib/4Pg
	 wbMNnPdoQIlh4vVHW8DH8/MZKHXYjw0qpk6Gjb2lw9K5IyatXka+6iLiRB29Ng/QUbrWj
	 mlKLNRSmmkFvIhucoEBnxXq5SzwREY830env62kWlNiNFgp8/HRzfNrRdT4KRRAN0iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE+GB4c6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6800606A68A;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE+GB4c6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705243;
	b=TC0/fciHgGLJZyJyM0ePQy+gpnD6CjJxj6fvbkwS6rqA7RRFPPdBgNodn6u6+GTK2es8
	 BW+K+JCyt/0lexI+QR/r/gcClNoFkSnYkgTHnT+bYDyd1pmsQVKP6ABQ73+Of062cEPla
	 0wZ2n4HczS3v1AwmoqSJGjRpQw3PTGsvXRf6FG3u6zf7CXBwvkpxtgWKaOxYll9l7FErp
	 Dx5GkeILodhLZZsk/aDuidY/iLlBTKaIwbOfsVMcusUz09tArnwUMtKNjKjWI1YUPil3q
	 KTaN9qz0VJvZA3Is1cG4nQr8s698rjnBoTNDx5KUFKre6KoOnrAAqcVpyXIIs75/3Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705243;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x56FKqIaZwj9aKMpuA/Bxx8T5jolHEYWcmYisjQtOSw=;
	b=vf8RbHrqY6SPSUL5RbX8opbSGgIf79pTGsO0PDilyyKBc9DGuQEM92hBLg2ByHxSbVFg
	 WmfN22PQUKu1rSWSYqKsDumc/IMr02gWwhn+JcpRf7RYMuSZxdoUY5y7fNHuE6dUfnndC
	 i0opeWu5gtXkWy7FIFcUmfYFRNWe94grUwPepECiJ2nJE1xqilMhCElQ/ye713dhsUaV6
	 wiOn6D43mnonxubJnXpeUtRW73P0ergEULHv+jXPDGB4uKWArGVhOBF2wd419BSh8E7m+
	 e3x3ZtpTMioz00XnslvgxGaZcmJaRWFzqahyQMSQwBQXHMoEJ/5zK55zlslxDyZ51kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A03431F000DB;
	Thu, 31 Dec 2026 08:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705243;
	bh=x56FKqIaZwj9aKMpuA/Bxx8T5jolHEYWcmYisjQtOSw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kE+GB4c6x/ZtF7zOZxsFjwdX8bE1Wzkc6ZjJpSL2WtCbmgYV9zTZSEJQAneWE3N0C
	 N/bRaAwtL03tLtXBeLMzM8PhseSR2WVK4AeK2yy1dk2BJ70Vs3NfXJuIQzxPPU6XgX
	 aCTR2dWST6g+yjIshZRfg0KOKTw95SoMlB7ellchJhQSMT9yHXw6MGh0/Xmovp4jqo
	 oQytxxA9DCEAyz0/C2WaCRh3HJzpYM5kSPyVy2YTeSOZ9WSMyPp8yaEniRBbbPqWCA
	 LGX04SQ7DXHUtgUtc3uAhztcWG31mZWbqsDi7n7UYYABmXchm+4cJyVAfdO/EXtVFU
	 AzHlEv4yjiXxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3A5458DC4;
	Thu, 31 Dec 2026 08:20:41 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 00/11] ceph: take fewer shared locks and cache lines on the
 hot paths
Date: Thu, 31 Dec 2026 09:20:29 +0100
Message-Id: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTuJbbUQrmJclHEqYwiQTjUa0
 rtbdPkW/2+gnIQV+maDxC9RWeYKc2iAxjDfGeVWDfZovbHOIPE6olKYwiCT5A+2p3j2RC6atoO
 arYmjvH/Ly/VvfQ4Pprx/oJQvUnxzwnQAAAA=
X-Change-ID: 20261231-ceph-scalability-74f56cc3f178
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=5239;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ZY+AXDg2B5Ea47Vlc9LYDJeTWHBNjW26cYBLlrs94Lc=;
 b=QGqQ8CS56YQwx9QlCJ3jb5ZpDcn4xKqMa+A/YS75WQ260rm1ffEc0M7jyaYyUK1Syk4VeRKmj
 IYeCFMtFNvgAXoSLgyhBHX7SYIUK+QTrX/ecRj2FEeYmkVmPuVVZkyq
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

With many threads on one mount, stat, open and buffered write of cached
files do not scale: 28 threads that stat a file each, all in directories of
their own, only get 1.6 times as much done as a single thread.  They need
nothing from the MDS and share no file, but they meet on the locks of the
common parent directories and on a few locks, counters and cache lines of
the mount.

- Patches 1 and 11 take i_ceph_lock less often for reads and writes.
- Patches 2 to 5 make counters per CPU, or move them away from members that
  are read all the time.
- Patches 6 to 8 let a path walk stay in RCU mode, without i_ceph_lock and
  d_lock, as long as we hold the caps or leases for it.
- Patch 9 does not build the path for the check of the MDS auth caps if
  these cannot deny anything.
- Patch 10 does not move an inode in the list of delayed caps for each
  write.

If the caps are missing, stale or being revoked, everything goes the way it
went before.

Median of 8 runs without and with the series, on a release kernel in a VM
with 40 CPUs, with one MDS and three OSDs in the same VM.  I/O is 4 KiB;
except for the direct reads all of it is served from the caches:

                     1 thread         8 threads         28 threads
kops/s            before  after    before  after     before  after
stat, own dir        383    477       705   3748        615  10737
stat, deep           289    388       655   2778        570   5088
fstat, one file      963    978      2477   7573       2481  18664
open, own dir        190    241       412   1315        382   1231
open, one dir        206    248       407   1296        387   1226
write                495    507      1880   3917       1911   7757
read, one file       688    687       718    886        725    871
read                 685    687      5418   5453      18526  18823
direct read          9.6    9.7      42.4   44.9       60.9   63.8

28 threads, us       p50   p90   p95   p99 p99.9 p99.99    max
stat, own dir   before  46.1  60.2  63.0  68.6  76.8    138    976
                after   2.51  3.12  3.36  4.06  8.51   10.1    694
stat, deep      before  49.2  62.5  66.6  73.7  82.9    130    613
                after   5.18  7.62  8.51  10.5  13.3   16.1    534
fstat, one file before  14.4  16.4  17.3  20.0  22.8   35.1    468
                after   1.22  2.38  2.78  3.57  7.01   9.15    529
open, own dir   before  74.8  92.2  97.3   105   115    185    571
                after   25.2  27.9  29.1  32.3  35.8   75.8    564
open, one dir   before  73.2  91.6  97.3   106   117    273    865
                after   25.3  28.2  29.2  32.4  35.8   81.4    586
write           before  14.9  15.7  16.1  20.9  22.9   56.1    904
                after   3.39  5.09  5.76  7.62  10.4   12.9    670
read, one file  before  41.7  55.6  59.4  63.7  68.6    127    464
                after   31.5  46.1  47.6  50.7  54.3    104    548
read            before  1.49  1.57  1.60  1.69  9.41   11.0    905
                after   1.46  1.54  1.58  1.67  9.34   11.0    933
direct read     before   438   631   688   864  1196  10224  11664
                after    422   606   672   836  1147   9110  10585

The direct reads are limited by the OSDs; the difference there is within
the noise.  The numbers of each patch are in its message.

Tested on a KASAN and lockdep kernel with xfstests (only ceph/006 fails,
and does so without the series), a check that a client never sees old
attributes, names or data after another client has changed them, and a
stress test with MDS failover, session resets and evictions.

The series is based on the testing branch.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (11):
      ceph: do not take i_ceph_lock to look at CEPH_I_ODIRECT
      ceph: make the skip counter of __touch_cap() per CPU
      ceph: count the open files, caps and dentries per CPU
      ceph: accumulate the I/O metrics per CPU
      ceph: keep the writeback counters off read-mostly cache lines
      ceph: check permissions in RCU path walk mode
      ceph: check the issued caps without i_ceph_lock
      ceph: check the lease of a dentry without d_lock
      ceph: do not build the path if the MDS auth caps cannot deny access
      ceph: do not requeue an inode for the time it is already queued for
      ceph: keep i_ceph_lock from putting the last cap ref to ceph_check_caps()

 fs/ceph/caps.c       | 194 ++++++++++++++++++++++++++++++++++++++++++++-------
 fs/ceph/debugfs.c    |  38 +++++-----
 fs/ceph/dir.c        | 155 +++++++++++++++++++++++++++++-----------
 fs/ceph/file.c       |  71 +++++--------------
 fs/ceph/inode.c      |  65 ++++++++---------
 fs/ceph/io.c         |  28 ++------
 fs/ceph/mds_client.c |  70 ++++++++++++++++---
 fs/ceph/mds_client.h |  19 +++--
 fs/ceph/metric.c     | 161 ++++++++++++++++++++++++++++++++----------
 fs/ceph/metric.h     |  26 ++++---
 fs/ceph/super.h      |  37 ++++++----
 11 files changed, 595 insertions(+), 269 deletions(-)
---
base-commit: f5661c82a09311edac82bf05f08d74b188e8fc2f
change-id: 20261231-ceph-scalability-74f56cc3f178

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


