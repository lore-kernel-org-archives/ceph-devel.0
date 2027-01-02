Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864555;
	b=p0G/iOVyL3Bb1OBRqBLPzfzzFtoLSKRaD7xMPmXgAgWCdWyrqFX5sKQ7UpYIwXhGzloy
	 qO7AZPiTghfWUP3yHv78+S04YUAPQ0TERiwDen3kwuVBWF8d+Rb5C1PHQgBmhD933I4uy
	 Zy8iiuu186g8jgPJzEDk7q/KHcEzrrhmmmmACCcsni+ixK7pN/LgI+dYygFnxJJRcr7mQ
	 P8taCL246XuF5JjOpV12MQFd7hbbeFQ486/YCNwJcsyW16kUXU7vTFeI/A2cXa4tMmDUS
	 3EXIiDN4nhSYGnv06KpaoOOUd+bHRzh+XeSo1qvjT0RbrFbRTkaipxNghs2z6O8I36w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864555;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hI3wP2Dkfi9RPM7ivtnEGBgXy2AmPnE5uV7KWgs5nDQ=;
	b=DbUwuHNa1wE0QV7yuusDSJJYP2GSPXPh1tixKbcCIM/eoZnyMQHFS5bTBEhgYma1bONu
	 47EwwvwlVH64e2TOtiJifnZ9W94OR83/J5VusJ9PPPXcSX9SVCzk2JMba1Ba5pTDNCMxh
	 X3ENskmQEXs/cU/+pCfc8XobBMp37qBHl1cT0EnhEFJRBEYGtTsbXIMyqpiAVwKV89djn
	 2E/0cpwM3nU0bZcY9R8DFJ7gB9uDOQRGpCSGkbmCUY1gJhslgeP7GhVJlJVOMrPfNCHUR
	 J6wQ53i2IHUtXKhXJygMt4SUJVXTn0nknomyqYC75qiaelvPIUIPowbsDbuMMfW3Mhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdCI5pjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E584606A31F;
	Sat,  2 Jan 2027 04:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdCI5pjw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864554;
	b=IWOl//cNHkVkDFSl+Zgke19PVG0ej+RtspH1/63YzPT8OHYApSMINOnryo/JEzr8n7Tv
	 TOeI7PsmVxChQkhDZLSNLpiQAPwKhsk8dMDJNWq91YoL9dMxrQKGbztGvrG8zFGApkPUo
	 Nhg4CiTF97S+jkTjTeham1pHVj8vU/Uya4uMMfAhgQgzwT2gnXYqxXybRNrt+4j9kAw58
	 zm3JpflEyc+u6SHnyz94X33TREZCMmGWVweSieZ4O7b9T5Bl8PvZPEG/DGTT84XfMZxdy
	 y5OYBOZMZ50UBgG5eC3ppYFEoRcAt0ND9gCjloVH1JBSBSUISWJ0sEqEr0wam9IY+sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864554;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hI3wP2Dkfi9RPM7ivtnEGBgXy2AmPnE5uV7KWgs5nDQ=;
	b=1E4SnOMfYjPOdVOLrup1ceZPunxh46tMpR76MrCsXoOuATvgHHE6gsmeswVhq1MyxSm/
	 U3E0PTUoKd/jt2O/UOPZoHiCYll9SrqlpBL4ToJlQh2p6xZQabTLeXVdqmMyCKIlGoDl8
	 I9oi6gHLUijifOUDH6DIDFpC4YwYAzXnU8xWXOG4Sap9lfItiCCLDP9hin6SfJ5geyBaR
	 hx1Jd9e14EnpXwwViSh3NS/AvGKgJP33MpZjvUfyiEsog0vqPggUE2qjEheu+qMyrGs7P
	 Pf6wKSTlhcbgOPnQ1VixqKpw2BWA9/QdrwumG+juSO3deFM5GqY3uJhLkrHlG+suQXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D3401F000C4;
	Sat,  2 Jan 2027 04:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864554;
	bh=hI3wP2Dkfi9RPM7ivtnEGBgXy2AmPnE5uV7KWgs5nDQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jdCI5pjwz4he0Pdxca5hmcBCTrP0pfZM350MB+OlGh+IeQ7ywo30wfcxkY8zcElUA
	 +9VGQeOsjskHfXzt2JzLy7VF1tueljFNW4t8T6RF3Pygl1ttlpPmBFLsEv+AK1wcAG
	 c0AiQy69OAmG2b7baaPvkt/jWyWBQfOPQHzTPPgi8bNYvSmUlMlyS8Pgilp2HfxS5s
	 Hz1uWIDLIS6lhtbJ/M4G2ubH2SUhzRKCom/AhOiCTGUXtkQd1S7gvPoYCiMVofb4tL
	 Fc50WBANxBY2U34hAo7FC7JqUKMW7FAO/vx42OB3mJTjqPWCjrYUnPNZNt6SMftPr6
	 JPxteecHD0d9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C32159444;
	Sat,  2 Jan 2027 04:35:53 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/3] ceph: writeback and page cache fixes
Date: Sat, 02 Jan 2027 05:35:31 +0100
Message-Id: <20270102-ceph-writeback-fixes-v2-0-1563148144b2@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf8V07Rg6MfhY+R+GRRmmMj4o6SBKC
 P9uwbhzeXIfZzTKUVjNcTWayL2ohCYBrleGatdcGKRKbDDD3KLdAXFbwytKx6WjG3h5s0LGiN6
 jt7T1Jk3byEuQlufiy/osr0zd/DU3atEuxGHx9nbu/RSH/4reQgZ7R0xV6SqP+Ynug4YNhYcpp
 mn6AAn6ItXKAAAA
X-Change-ID: 20261217-ceph-writeback-fixes-0e22ff2f1c4f
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864551; l=2698;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=c7ZQE2N+NlzUyRH/wlYnnyVoGzuo5BsG2eP05EbTDKQ=;
 b=8/t7mu4rLCSTYQvdZoEWmsXHqIIdFChggp9a4KYk0fnijCObQYo0laEcj9nFZyQO+D7zHlUIQ
 JPPEi87wzO+BReEu0AjGFobp7eDgm6xPWaBecQTebvhdHXMlgkeLPpS
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

These were found while reviewing "ceph: don't let a mapped write
overwrite other clients' writes", in code that series does not change,
and are independent of it:

Patch 1: writing a folio of an older snap context from write_begin or
page_mkwrite oopsed on a NULL wbc when the OSD request could not be
allocated.

Patch 2: an AIO O_DIRECT read into a shared mapping of a ceph file
dirtied the folio in the messenger worker, waiting for a folio lock that
writeback held until a reply on the same connection: the connection
hung.

Patch 3: a folio faulted or read around while the file was in MIX (no
Fc) stayed cached after the client got Fc and Fb, and a store or
write() into it wrote the stale rest of the folio over other clients'
writes.

Each was reproduced on testing and checked with the fix, on a vstart
cluster with KASAN + lockdep and release kernels; see the patches.

Not fixed here: when the client loses Fc, writepages_finish() and the
invalidation for the revoke drop a folio pinned for DMA (an O_DIRECT
read into a shared mapping), and what is read into it after that is
lost.  Keeping it in the page cache makes the client never ack the Fc
revoke while the pin lasts (__ceph_caps_used() counts any cached page
as Fc in use), so other clients wait for it.  Nor does patch 3 cover
data read without Fc from the local cache (fsc): netfs reads it without
asking ceph, so it is not marked.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Drop patch 1 of v1 (fsync() losing the writeback error): testing has
  the fix already, in 0d669be7d23a ("ceph: preserve data writeback errors
  in fsync()") and 0166b80cb6f5 ("ceph: preserve writeback error on cap
  flush error in ceph_fsync()").
- Rebase onto testing and test again, no code changes.
- Patch 2: describe what ceph_dirty_folio() does on testing now when the
  folio is dirtied after the dirty caps were flushed.
- Link to v1: https://patch.msgid.link/20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com

---
Xiubo Li (3):
      ceph: don't pass a NULL wbc to folio_redirty_for_writepage()
      ceph: don't dirty the pages of an AIO direct read in the messenger worker
      ceph: drop a folio read without Fc before a store dirties it

 fs/ceph/addr.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++++++------
 fs/ceph/file.c  |  84 ++++++++++++++++++++++++++++++++---
 fs/ceph/super.c |   7 +++
 fs/ceph/super.h |   5 +++
 4 files changed, 212 insertions(+), 19 deletions(-)
---
base-commit: bdf85c3de6e273e7b5b17d71076ffaaeeb61f16a
change-id: 20261217-ceph-writeback-fixes-0e22ff2f1c4f

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


