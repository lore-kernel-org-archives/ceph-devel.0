Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666850;
	b=RnIXmA2AVw7ZMbVmmukv9JFRbXt0NDbbHL+DT4pU5P0/1SYaVRTTmKQns1KB+XWqB1Ej
	 sEHgjLm17HcmfA5PrRWPpzcJUspWBZjhXTwZOopL63xiI27TMSbvJzSwh86rngP3nGqqW
	 NZiLrCKcuQH/nNnvfCHQHrDV63bfIje7dcj09BEYLFasjX121FOErIyRumHGjM0M7wXe9
	 t770uyoIRiutExSJRuHBjSIYppRC8hecASrG04xYkNvP5buV5gJC0JoGkiWQwVUt7jbQQ
	 PLJgA/vyyfb22FlMd+aaJ6Bm6l6y1M4mx84ICojBpQvVTckzgOZtZkdquAuQnOTAUwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666850;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NYRB685oNjBXWLu9ZLxqC4t0deXP/2n2eBmhzZNTBF0=;
	b=ZMwRFMXQlPuVg21tFGPHLEJLRoIeHOJUW9lw6DOOyerZN7vkANnDo3xwEEiByEMy+kSw
	 VZphbTEnlR7zWJ/931EY+lyoI/9kGD+bqs6xu+7f9vaW6jIlBy0lzvFUC3mpSXJI9lA2S
	 1Nm10lFwM6KCScSFjPvN5CRTz0WUJ1C/Xm3fDPZPyJQDbgIAUPYZmAi9YZBn+Djh9tbRE
	 V9NMs0eNokGwGPhxSEWqx6SuoY4/QHsrp4XBc4Eb8COkqUis/TkO9csardy+Tu82/ruuW
	 e2R6w41YfPHBXf0/IX4viZsjna53tNLsXdKe0GKbvVgsFjEyzcXZHb/4kemar0QxlrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6+RyMxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6B6606A33A;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6+RyMxQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797666850;
	b=crqV/KleZ0i3i+IgYmN23g6vuel449cqLHeDN8f66UWLQOAjxLcBzFB/glxV1s7cIjcv
	 ORMs+40PJEkawVZVCENxbmFLOizeeHjh8XlxBXj8cizJY0wFgSuVsZppFoKlwgkH5fOQe
	 TwlSDx8p6ooJiSUeBN9Q2T2w0YbCWYSax0RDzGx0jzsMSktaAUCbTfYhuxFqPHSTXVJIb
	 fPeZ/qg1usPRImCKGSceSD8rt9rvxWXwZeI/XQ8/qrFGpqHZa+4Bw+1atxYgCvBkBo+de
	 eNK4k9rVKJA0iymL1KOOhDqr96f4WcD7rnAncJFjSurMi1udJsq3siB0xiWNpyRnkAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797666850;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NYRB685oNjBXWLu9ZLxqC4t0deXP/2n2eBmhzZNTBF0=;
	b=XENNMNnOa8UICPjR2jI9G+ofHLKfDzFEjngF+J6qOz5NNwDee90XCYFYGiCW17tyBRFQ
	 ue1i/hfSlxiP8mHlGtfkYGLCC2qtvvGl0ixBYCgWJNBIKLboYXS8eBnWQouobAdQ71q8k
	 VRYGAQuFm69agSlb4A9n5KRWWoflpSvzBJP4OZG54jsLqRPDoq0FfRkedDT8oc2yXxLTw
	 vsiSeIaDPQ/Eg0FuVn5xTpqvAVdchzcfakjecRE94kQCLCMae7lnuwSA5ubXdCU2XoHQP
	 rKzY1YyHFopCPBTnUqPcXkypQK4r/AMC4OVtg5V4iWqnpYX0S3DhkbhscB4qllU/+Yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 155C01F000DD;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666850;
	bh=NYRB685oNjBXWLu9ZLxqC4t0deXP/2n2eBmhzZNTBF0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c6+RyMxQ/5+abTf3t/ryq7Ydq9GYYFm5rS9hN2+PvSoOvI689WneRwIriuK8KlyGy
	 GX+FyzkuAL69e3Ut/otlMU/0fR8XTWcRjf+ixI0Wy5XQQx5txBQcYvgC6N18NO5R7W
	 Qu31mG/W+VqFYkeX/01+umRhoFz3pq2PWA2IjHI/4+5uQFoFwuKrHd3O5iC8S2O5S0
	 2ZlB9gqf98lVtc7Cr8oQVL+lClwP1P7gmtsOqPlDgmu2nJsHt9zQt8CwbsjMcQb8Uq
	 xPIjneqilOgqGk/GZc61l6j1kSe/IshLFw6BT2FtgSjPY0BuGyxzJQGUxiUqJzq8jh
	 Zp6iorZs+xIUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6953255754;
	Sat, 19 Dec 2026 07:54:09 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/4] ceph: writeback and page cache fixes
Date: Sat, 19 Dec 2026 08:53:55 +0100
Message-Id: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCUBCE4VeRvW7Bs0RBryJd6Dqbm2By1koQ3
 71TXX4M/2wUyI6gS7VRxsvDH1NBOlSkQzvdwN4Xk9RySpLOrJgHfmdf0LU6svmK4BoiZmJJj0Y
 lnTN+Qymb69/x7O7Q5ftF+/4Bbqsw0HgAAAA=
X-Change-ID: 20261217-ceph-writeback-fixes-0e22ff2f1c4f
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797666847; l=2352;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=cxQ8/RsAZlvazj41HyF5O52Khg5FdVynzk2U0Iqo7ss=;
 b=0pNFzjkU5j11YFuAP8Btr8+poo3zqG3NkGJkQhoE1NIafGNQpBgEb/Jnjy4i5AZ0dHkqwFHgJ
 6bsgKyFwvGJCIAqr9udVyKHx37yhSAA+OUvelc9+Jj7vAZ2JNHe8AJX
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

These were found while reviewing "ceph: don't let a mapped write
overwrite other clients' writes", in code that series does not change,
and are independent of it:

Patch 1: fsync() (without datasync) returned 0 after a failed
writeback, and so did an fsync() restarted after a signal.

Patch 2: writing a folio of an older snap context from write_begin or
page_mkwrite oopsed on a NULL wbc when the OSD request could not be
allocated.

Patch 3: an AIO O_DIRECT read into a shared mapping of a ceph file
dirtied the folio in the messenger worker, waiting for a folio lock that
writeback held until a reply on the same connection: the connection
hung.

Patch 4: a folio faulted or read around while the file was in MIX (no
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
as Fc in use), so other clients wait for it.  Nor does patch 4 cover
data read without Fc from the local cache (fsc): netfs reads it without
asking ceph, so it is not marked.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (4):
      ceph: don't lose the writeback error in fsync()
      ceph: don't pass a NULL wbc to folio_redirty_for_writepage()
      ceph: don't dirty the pages of an AIO direct read in the messenger worker
      ceph: drop a folio read without Fc before a store dirties it

 fs/ceph/addr.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++++++------
 fs/ceph/caps.c  |  20 ++++++---
 fs/ceph/file.c  |  84 ++++++++++++++++++++++++++++++++---
 fs/ceph/super.c |   7 +++
 fs/ceph/super.h |   5 +++
 5 files changed, 226 insertions(+), 25 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261217-ceph-writeback-fixes-0e22ff2f1c4f

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


