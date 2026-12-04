Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796343735;
	b=IfkSAzkbXB7YpCYJC9ZiY5Z1usdVsQBSE9uMEZnZU5M2PzMueOT9s9p2Wu7GyqlS5VV2
	 X8vIIsdUgdt0IGk89rfczL3LEynAZ+5McUu68zuS9F9NnpzKaHO0bvBY7zqRU5J/LT0gt
	 M/UYjxYI9kQWqa4C/T4OI6Fb4imTK7TjShpMgemKKOgZhOAbakmQUK/JhOQIdRIDxCdLW
	 JJmsosfYoNwcYpapXA30CVZU1I5f9j0bGbs4IG3iR6J99VWMJ4nAf/uNX8MgxofCPMvzo
	 6mBX12dC+Kgq18SPbOJzGHbgfNoEnMbzD42pcOfxmVJWRFaCx7dFuPqvz76hmEXSZiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343735;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HpCKozkwFVjShS0y4WepD26i4ZIPgoidSfa58+MlqCM=;
	b=ZL6BhqFT4osnb95fkVIft3g1pR/G5eRQ1u1hRCJChWXdG2wu5xzzGkp6IjGwMH1GsWQ0
	 TR1Qb+hWYtcZ7hRwODO+Oso998H9J3jZY47cT641P9lSIMt2k8EbHhngJVVKDTJbiETHY
	 QdlUEKUXnRozZMeKGWD2tG+E5RLQECMlyvxqxrEi+mRFIOyrUUrzU+GvhDwdqQmseA/Tn
	 JbnFcnhWUB5nXNlNw+Lh7h4UYCk05pRW7y6pMrSdIpNG2Uqrf2MFOYQlrxp2GzgCKvZ25
	 EJPFDo7Wru4p9JJsRC0eaUBRecAF3ifGzABG2mBvvHb3VJtUnS5GCNjUJBUcmJZtdtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuxQUIjZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42EC606A322;
	Fri,  4 Dec 2026 00:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuxQUIjZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796343734;
	b=IcYCLwuKR6AUqRwaTWzU7034IRi3/0tKxWKcpTH68FTrG9uA6SmhSQTjbgjCiYtyq+ub
	 4+jMbEL7NhnQX4l0WnJfB7PXpeZbwk4I267aPDNVsf8UjL2uejChrDRUfa05VJ/jDcmIi
	 RNXlQreEN9cuwJ0nK82eVLZwRFU7DNLRuwubdaXFY0UfOE2APU+HoHITZrd+Xnb2DvyOW
	 LfNhtgv/o+W46Mlz9pzOdnS9b2zBUf9jaz6oewyMJNZTonmATWE1nE7OEaI/pYNuR1F40
	 /rlcxrSEufiZae2di1eUzqrMcgXFYsMSHR1cI5/nLTnISXJfMJ8/bf29KQr3excXT+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796343734;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HpCKozkwFVjShS0y4WepD26i4ZIPgoidSfa58+MlqCM=;
	b=rXFtQoOnjq7Uz2paiR5ExRdOs9qlYjWWyNkHRyuYhiyfQ5aB5gV47Eprm1wHj7smzONE
	 otrt7xTTLP5zhDfo/jG5t+hlkPtOHSAN3EweJhPBzlK+VG9BMjqCRfl12Rr7xrAngnIj+
	 ke3FM2IoyTfdrIBftKXVAOLgcfExzBcamp1zQflvl2Y9Jy3RqF8qZ80ecIT0O7vc/UbXa
	 nV7tMP0EAU1J/1UUgJKUhZ9PSjlyCl/8k8O1WM3P+7B31bWpKv7Pj1FT2g0qBRi2ofmV9
	 7+PF9YSQpeyma6Ck1LJA390hZXm37IEVr8777rUkQlKfwTcI1urcMioN2vGZQ4Sr05A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E99D41F00897;
	Fri,  4 Dec 2026 00:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343734;
	bh=HpCKozkwFVjShS0y4WepD26i4ZIPgoidSfa58+MlqCM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NuxQUIjZXxgrv77Vlo/+SCfYH/4mGvt3b2jvtWoT3pHIlFdFho//GXtJiTDwVn/Rc
	 G0a1fcWZdfh++4PAYUJ9KFkcwn9+ky32f+ush5Fvp77Py59jDUQK8P5xqnLUOSK28f
	 D7m/WwhpVgjNj2eHHP2G8DK6TCrE5bAtf84FuYbAKcrQDerHzaisJwXEtoLVI5jiRo
	 OGaxk+t+LvONWTTy722QkwIdBQh5+684Kvyydv0H/KOFokSlTa2ffKJQvw/Rgpxnws
	 4MGEPYE0C0F7BYfI9eQYJx2DidBlQh/Z/cdMF7QxGMqG+KxWt3tagvhH1JHjAzhS0E
	 hxNx/C4h94oPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F8D44135D;
	Fri,  4 Dec 2026 00:22:13 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/2] ceph: don't let a mapped write overwrite other
 clients' writes
Date: Fri, 04 Dec 2026 01:22:10 +0100
Message-Id: <20261204-ceph-mmap-no-overwrite-v1-0-323689b39a29@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQhOLCq4iLZvLXjtAkTGoVS
 u9u1OW3eG+nClNUunQ7GTatmlODO3Uk85juYI3N5Ht/dr4fWFBmXpaxcMqcN9jLdAWHIYQpOvg
 oQi0uhknfv/H19nd9hgdk/d7oOD5I9aA3egAAAA==
X-Change-ID: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796343731; l=2687;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=C4nhnoD3Q+0lQuzkbkQRJtdgUvjC9iJ8OQ+/12q0luo=;
 b=yqJcrQlW3UkVztZiSYYMHBWBSRH3e77iVqwYSM0wCAOFc3Tyh6kag33cHNLL10Mg5P7EBNoEB
 af+fxa2MNZWBdyF2OgPudUT8z2nQ1LPn4H9YmNyjAlQ+VAz3imK4JTE
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Alex pointed out in his review of "ceph: only check the caps of a clean
file early after its last close" that a MAP_SHARED store on a client
holding Fw but neither Fb nor Fc (the file in MIX) dirties the whole
folio, so its writeback can overwrite a write another client has
completed.  This happens without that patch as well; this series fixes
it.

Patch 1 adds the CMPEXT OSD op to libceph.  Patch 2 keeps a copy of a
folio dirtied that way, and writes back only the bytes this client
changed: as WRITE ops of just the changed ranges when they are few, or
else as whole runs of folios behind a CMPEXT of the copy, which falls
back to the changed ranges when another client wrote there meanwhile.

Testing, on a vstart cluster with three kernel mounts of one fs (A, B
and C), KASAN and lockdep enabled, 3 rounds, no splats:
- B stores through a shared mapping while C pwrite()s disjoint bytes of
  the same pages: before, C's bytes were lost; now none are.
- B and C store through shared mappings and A pwrite()s, each into its
  own 64-byte stripes, for 30s: every byte is its owner's last write.
- After B's own writeback, B's mapping shows what C wrote afterwards,
  and B's next store does not undo it.
- fsx with a second client holding the file open for writing.

Performance, release config, B storing 8 bytes into K random pages of
a 1 MiB file and calling msync(), 30s per run, median of 3-5
alternating runs, ops/s:

  case                         before    after
  MIX, K=1                       9403     9422   +0.2%
  MIX, K=16                      2072     2089   +0.8%
  MIX + C pwrite()ing, K=1       6677     6765   +1.3%
  MIX + C pwrite()ing, K=16      1513     1502   -0.7%
  B alone (Fb), K=1             11577    12254   (noise, +-10%)
  B alone (Fb), K=16             5289     5275   -0.3%

p50-p95 msync() latency in MIX is up to 40us higher, p99-p99.99 lower.

Link to the patch Alex reviewed: https://patch.msgid.link/20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (2):
      libceph: add the CMPEXT OSD op
      ceph: don't let a mapped write overwrite other clients' writes

 fs/ceph/addr.c             | 757 ++++++++++++++++++++++++++++++++++++++++++---
 fs/ceph/inode.c            |   1 +
 fs/ceph/super.h            |   1 +
 include/linux/ceph/rados.h |   1 +
 net/ceph/osd_client.c      |  10 +-
 5 files changed, 722 insertions(+), 48 deletions(-)
---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


