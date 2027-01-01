Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827601;
	b=aCswiUY0fQjzWiO1vPgk/kPsfy8Ni5ZMbuZSeUA47IbavDdPfuzsABzPbqsvRba6oIDE
	 pekq24H7RdlyIIARVS9c+eW9ZazhXvWOSOcjHaE+m00v606zAqNtBra/8U4zMy8bv+Ukq
	 kCN7RjTF1nj/UBC+fmeb8G5NA7i4YaNq325N6m5882ibjAXkNLIsrLCUqPTqWKEZQ4LTb
	 nS8R2aSY2H6kq8FkcO2xBCxVUU1vL3eRVrjpY3bFBKtkQlZIAEl1m8IdQ2v5BqAUZSm7+
	 YCBQETxlSWExO0Ch92LOM5eGniqYmWlYzZRv9KkHlAF/7Wsjf39fexrW+0mxGVSfV4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	b=UyZ+M9Wwme+cwZNWcQYefctlrP5ungN8606bpa+bM4pF+L+F/UqNP5vgE2brr8RlVftH
	 NIho97IU6X9FrRhF185/s5C5EEKBKpOGA6L7h+5LKX4Viwxruo+FrPyH6EgLPItgB9ScW
	 4wCiRtMvLOXQBmovcEUEL2iFRXjVfCp7VqeYY8C539pbr2EIWSea3yoGMjRxI9ocQtWsY
	 l/wBlwhVcIT07YEaoVad5xdV32ITWstmSC4eJKQFdrHh1E++xlZZP19f5SA8g+HzYzWvM
	 A6gM9jZXJkkJuSiXWukWbKZBn4MSUYH/JISoi14zZ83nnmatB3+IXTJT4F6ehuC1Ynw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIm4BisW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E860A6F69;
	Fri,  1 Jan 2027 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIm4BisW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827601;
	b=C+k25StY0AnrSsDtb8doMeY3MWISIQH2q/3F1jX+xgTtvXklRwqCs84GRGD/u0mK7zs1
	 ACQ5pABe1qq6Y+jyoAidh7ND2ZrujyRx+IqpG+d/8cd2JfHy15AqNmxGdBTZJqLesBvcS
	 yGoFx4i+mgRQVehJIminJwPmWBgCiGBEbcP3nQPy39eg+q7uwJR2ZQ2xfbcDaSu5boqoC
	 659ttjtQWRysBoMVI1023ZdGihCmB+NCgjV36S/dJG4RUIwB0i41sphY0CeLnNmcepaAf
	 CMvQCuYy34LLUkU8NNQt1hf/AmSjrAVHS1wIuqjvw2S+wg2O4sKHq6j/vvIJ/pM5qUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	b=IaguffXSDLQ9yc5bgQ8c3tHpYq3GQ/K6RRjZBBTw4Ctok7CgNDt+jxAFPHs3sTGCIZ2o
	 6m1pIDoZpcbD01dp3b+/f3dSMlj2Egt32geEnSH97T/zf7aDwFdXyI6E8ua6K4cofzE23
	 RZFs4/I+2wVK94T3eHf1jlCr+K7mDQiOgMCXF9yhF1EaQyyoYqKNzFtqbDy+ZA9dglCTB
	 iobJPtEY66BFiJW9vCVI0z3OnK8VmFCnGPllDH8E+BLpUldRtCVa2HnEwXYNTIp1Bpnus
	 nxhbkeFOljRnNC8oJIpknEBcsjNt2Xp5uQefJDqTnx4DsSQ9KoH/9/MJOH1VWViSOAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C48BC1F00A00;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827601;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DIm4BisWyU0SLvcfjSbC9BfaKR+t3EfRzoCwabSelQwpxjfQztFGmkPMj+Ne3A+FE
	 +H9aupBpaTT2DBgAyiAvctPSeeMS5yuPtDCkKIG5l7AwNgc1XVlLpCNHYqm5F3NwaN
	 BXmYp3L5dHVeBFcwz6n2kYDZs2VM+X/qYxfIEB+8AHy3vIsXFsvc4eaOYUW4lqMqCf
	 pTqCuUQAhoHAimiIk3xy7prYbSA74Y0gq4R6ku7mga5q9EAqhHtP4Qg3+WtPdt8i1p
	 dcoUAfDD4r+jQU+fD5ivGnIx/8XwnkJcNlhb5CWwJuQMz6BmBtP5vhmjdqoJA2ZCII
	 2QGrMdAnUlWGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BD1755178;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:57 +0000
Subject: [PATCH v4 30/30] libceph: advertise SERVER_PACIFIC and
 SERVER_QUINCY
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-30-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827589; l=1542;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=euFO/nNV+7lTZT+ffMRYJVsgG4KuQ7x86ipox6L+49Q=;
 b=QCM5zhwoyMVxA5drBXjfzyJY20ZKQhUt73AcYI/t1NyYNbFuHlS6Ym3cbyFQ9GY+4s53SbMZ+
 GI1EQD52jGNDnEToiYgCAwKgFscuz4F4L5qpCMMV3+BZk8LVO79+Yt6
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Neither release changes anything a client decodes or sends.  The OSDMap
is encoded for a client with no more than OSDMap::SIGNIFICANT_FEATURES,
which has neither bit, so the maps libceph gets are the same with them
as without; SERVER_PACIFIC otherwise gates manager and monitor paths.
Nor do they change how the cluster sees the client: ceph_release_features()
asks the same of a Luminous through a Quincy client, so
"ceph osd set-require-min-compat-client quincy" accepts libceph either
way.

Advertise both: they claim nothing that libceph doesn't do, and the
release bits libceph advertises no longer skip Pacific and Quincy.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 4aa0bffa0be4..9b6285b034f3 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -211,6 +211,8 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_OSDENC |			\
 	 CEPH_FEATURE_MONENC |			\
 	 CEPH_FEATURE_SERVER_OCTOPUS |		\
+	 CEPH_FEATURE_SERVER_PACIFIC |		\
+	 CEPH_FEATURE_SERVER_QUINCY |		\
 	 CEPH_FEATURE_CRUSH_TUNABLES |		\
 	 CEPH_FEATURE_SERVER_LUMINOUS |		\
 	 CEPH_FEATURE_RESEND_ON_SPLIT |		\

-- 
Git-155)


