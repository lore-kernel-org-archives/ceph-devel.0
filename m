Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174499;
	b=3gXcuA30Kh2ULp4LRlaD57NgUnkBCxzrTmtLf1Y7FTelxlwLLUU6om4eou1izNlYeqg/
	 GyaNjiAAz2PcMh/637KHP0pOPFsqOvyGrUxv6rQTlZ/nGkmIZlWBljXfpRcCrUdQmY5Vy
	 Xub5mM8rIURHddPHshIluLN88B2riLZaZtlqxHyyPyGmmtxpKnBFdGZDq5unXbkuWrV1M
	 IlVD00tVV/lDEZp1u1adQPsu456Kg7NHZfjMobRXMckv6oZ5v+BuoGASEH3hbON1qGAVE
	 7wPsF+dbFgsgI+jjlg5BFfoj7KrB0jneDusQrxga6uaI0lpvwr6WmKPOT/XZM98Zz/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174499;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qsQGM5RCkngCFp63C2nMpqra3jAZZYukuO7QXtBWBu0=;
	b=ZA0iz3eN5HvmOOiGtkeKsir2t+drxqsNwhrOeU5cYgjnCHeHCZpQNGt9hUg5L00d8HfK
	 pHeqKeFPS1yHKJsIDmB6NdZ6weLQg8s2aVEPHwHyjlGJe07TspFaB1A2o6GWyNLmEP8Sy
	 /oSxyvrArQZSVxsm64xY0TjIKrkTU2ZRy/dfTMzYfanf6d3Ct4FB0M690unZ3ORHbrYo/
	 sHo6y6beEPcgL/XyxzX3CFkgr7S8BAWsqT0bTdaw/tjX7/P+Crdlo7w5DofWT8W2nI4J0
	 E1RkEMNEQs0ID7bgdhstYG3OH1tqjEI2wTeH7uG7Kly1oDmw2LVNiCV4Aphe8eVeIiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INXUvvZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835BF606A31F;
	Fri, 25 Dec 2026 04:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INXUvvZi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798174499;
	b=oHyK+i0G5sFc5Hv+/NulvRCeUkaf7UN+CkO+zSYQuu8h8Ue1nhmcIoyT7nW2O9aVWnBp
	 Fdhgj5D/Dq08nWH87nWxphpcKAcBXl0hHqOrzBMwm25EaTME1iXY480G2TCADu5uN0yY2
	 vbEkU7y2F10AluUCSO7VH1eJ/bqMLt/7QRpcbLoG1MYWR+Tm0pAVewis43gvAd+gA9hu/
	 /Jv8/vgVAUIBWn+J3q9WJ0XyaaUePhN2PI+E/CuX2ZaC0nZ6zhIczWrhUYhOhGkrho5ic
	 MwGDTl4JG3U0T2d8VwQbLsbEYf22De3hEh7SCUPPXefdcwE+s74e825uetZNi5G6TOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798174499;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qsQGM5RCkngCFp63C2nMpqra3jAZZYukuO7QXtBWBu0=;
	b=vetoPuKMRnh4ETC2jE4D95UqIaPOMEaEYSjaYNaoZ4IKXiKCcm/J4csmnK2zcQ302a1w
	 ccTvIHH7UsP32kM0tmEjrQYha/GwYk/T+i6uvBQP87M1187iUj2PAjKTKisfzhAyvL6CG
	 j7jRYSVsUpSkbjOt9yJyDXC18NNfOW/RrmmNUapv/F85MrtkRue2zwqh93/omrlMYpeET
	 1EXoCUQpyH5kSbM8t2xvs6X3raVLC9+l3eOwQailASrp09NVayh8yTVSNSPUaRRR1cWx4
	 Ulvr66ytV71oJdaupkXDN6/9pZHuFoDkcOA4JGZ2mPIXU6njwOThtg7OHda3FL9gJcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C82271F000D9;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174499;
	bh=qsQGM5RCkngCFp63C2nMpqra3jAZZYukuO7QXtBWBu0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=INXUvvZipGuQQe0I42ehkT51V71uztTO9GSPTJ1nygF5pvmsMQzQRHQR4A4DRNILx
	 sqnyw2w8cj/xn5BEycZVsYQCKsaw0CLfUSWTc4H11yOb+l/HhplfWI2CFdL4jRMw9j
	 HketTFVOXAAzgsyBKfmzjRVY4xIy+FAYuSgquiyANIkDi1nCLbnBK6w5ZNaPQArEG/
	 /EVy9WlVRDsgEg4+TKwiy2t7aDymAdJmC15XF++o+INKy4pmFUsEeZ4LQ9K3+imKAV
	 aetowvfBkINEJc95mIIWseksV+HSpDExiwf5hUSHxcNXwVrsp/5jiYMYaYQ3YfDXTp
	 V1xnyszaiNFSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2142F5782B;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/3] ceph: fix garbage and lost data when a file grows
Date: Fri, 25 Dec 2026 05:54:49 +0100
Message-Id: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBSE4avIW2tCU5SriAU1eBY0LSIRd1csv
 0zmv8jDMTxV0UUOB3tel4A0jshM7TJCcB9MMpF5KqUSBnYSWAdh2zBqo7OiKFWvNCh8rMPA59e
 rm99+72aY7Y3QfT9i3eUZcQAAAA==
X-Change-ID: 20261224-ceph-eof-page-8c857794d48e
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Max Kellermann <max.kellermann@ionos.com>, 
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798174496; l=2907;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=QVitB9HobTkM832CwZDJHTwsbVHTI+0DJG5OSbJMbgM=;
 b=e9/CoxcP4Pjn5M0zHBvvVNGKo2WEpK2R9dB9Ylfks8Y0MwEHVskePSXwRx+qgijz6CSuEbnG4
 MGI5aeNS6/4B+NJuFM3ogjvU1htkc7aJkpcp11RIjvIBUD1kJL5Wh4s
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

An application can store something after the EOF through a shared mapping.
ceph never cleans that up, so when the file grows, garbage appears in it
instead of zeros, also on the OSDs.  With a snapshot, data that is stored
after the file has grown can get lost.  This doesn't need "fsc".

- Patch 1 cleans up the page at the old EOF when the file grows.  It also
  fixes copy_file_range() making a file shorter that somebody else has
  extended meanwhile.
- Patch 2 clears what is after the EOF when the page is written back.  It
  needs patch 1.
- Patch 3 fixes old data being read from the cache ("fsc") after a file was
  truncated.

Test results on a KASAN and lockdep kernel, failures of the total number of
files tested, without and with this series:

+-------+------------------------------------------+----------+---------+
| patch | test                                     | before   | after   |
+-------+------------------------------------------+----------+---------+
| 1     | store after the EOF, then grow the file  | 42 of 42 | 0 of 42 |
| 1     | same, with writeback at that time        | 18 of 18 | 0 of 18 |
| 1     | store after a snapshot and growing: lost | 20 of 20 | 0 of 20 |
| 1     | write during copy_file_range(): lost     | 8 of 8   | 0 of 8  |
| 1     | xfstests fsx -e 1 (as generic/363)       | 5 of 5   | 0 of 5  |
| 1     | same, mounted with "copyfrom"            | 5 of 5   | 0 of 5  |
| 2     | store after the EOF, fsync, then grow    | 16 of 16 | 0 of 16 |
| 2     | same, encrypted file without "fsc"       | 8 of 8   | 0 of 8  |
| 3     | truncate to 0 right after a read, grow   | 16 of 16 | 0 of 32 |
+-------+------------------------------------------+----------+---------+

Random I/O with truncates and mmap showed no wrong data without "fsc" (84
runs, and 40 on encrypted files), and KASAN and lockdep are quiet.  fsx
with O_DIRECT passes as before.

With "fsc", reads can still return wrong data or fail with ENODATA because
of bugs in cachefiles and fscache.  These are fixed by a separate series,
"cachefiles, fscache, netfs: fix wrong data read back from the cache".  It
needs patch 2, so this one should go in first.

Based on ceph-client/testing.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (3):
      ceph: clean up the page at the old EOF when a file grows
      ceph: clear the page after the EOF before writing it back
      ceph: truncate the page cache before resizing the fscache cookie

 fs/ceph/addr.c  | 104 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ceph/file.c  |  27 ++++++++++++---
 fs/ceph/inode.c |  12 ++++++-
 fs/ceph/super.h |   2 ++
 4 files changed, 139 insertions(+), 6 deletions(-)
---
base-commit: 44e42d117715711c86ac37ede5a11e52dc819903
change-id: 20261224-ceph-eof-page-8c857794d48e

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


