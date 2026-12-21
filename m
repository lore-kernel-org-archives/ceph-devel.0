Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871091;
	b=zidrlsAEhq2nNcGLdL3bCpanjujftIHblICVYvqBEw7wcfP+rOwtCDd4RQM/rxJjeR9D
	 c6w6ib6NhL3VYFgwm4pXgudYzaBYSdaCd6M0kcPyEixMvEEEkwgoAwSoRCCgnv024j6Bf
	 7Vzaq5fXqttw+J/RvSKpq+YQbBKrRD/32YaFC2hwhXKptz2xbdK84Ul/h7+vhp3o78SN3
	 FJjWN1/vd/2POadYiozu2Eyijl3OnDy7f+hv43bMOfz/jAsEBZk4jhhTBc69iHLcAM8Ws
	 0awRRQChiYeLDsK+fzddtzJGkFfxdbCETQt1efipu25FZ06d1MPkEkXr/mSNRxOCEtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871091;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AAbwZs8OjQMo1MFNYAeYPQVoF6YLhnSwM28n1DNZAl8=;
	b=L/7URECXbdrf2Qqzcmyw/LAfdMAEoRz3/rLE/BPVhfyV0/Vs8JHPLU//UCdwkKEQjztD
	 OtJv4cRvCD9wdVEykT7HuE8o7rsaOVNlrdFBtCBm1YgVC/OKWa91oFApN7Ogf/byiimu1
	 1PZN8YTG7juH+1AGNNe0Pab7yq5hjt1yA5wpdrvMkfAP4XyDPS+Im4gcuJj8xnxjds6ez
	 MqDhxlYXoMKpYg65tuPtQ1PlzJmS4uDa88ukTE76MLeq1v5oxkzF7lwKkQDdcPtuKoGP0
	 NJ5Egc6Gv9HrKPAYti9zviEiLBQR1l2L9Acv5flT3vfEzgTcI5jeHydZYuqPvy8IBqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aEQFi/Xb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797B660A6F69;
	Mon, 21 Dec 2026 16:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEQFi/Xb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871091;
	b=y6+lqpBJXfi/w5x5cvOJw4gbibOJNmWdfxZxp3tpYi0o2lhFbzxN0TpDaHGpbiM3oSob
	 up5umSyywoSZceQWH05Ogsni0sr5A5Pue2vTxoH3y7j4ZK5rbtSOTeKc2efJOBilW8cPM
	 cfF3mBakdhxmsTdQiubEf9n8D6mMxG18AGygKb5Cw2qC0azL6b5tyl/dUzXRZjweZ+Wu9
	 YZU+ZtZ9OMcUtQ03I8KoyCqjaI1VDz/Dc9Gn+xmFZblHoz4Ly4lCYmbBMQNf6y9hBtwW/
	 IadybigptiEkhxOn2KIfkc3oYGe1R/rm7l+Fv6iP377wbrf+va+HYBGYojF2pkqRnKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AAbwZs8OjQMo1MFNYAeYPQVoF6YLhnSwM28n1DNZAl8=;
	b=MVZDCbL49iPZdxM39nAk7KMCSZITiqm/6Afz1OSvOaJDDzFDNoUQbpexVeDcuRiQGQTU
	 ZeHvSccVbb7pIEydDkVPTafEFUqbItLQko2D4ms8niHjfPs7XRGnWQD/ue1nZomzn3jF1
	 I5UHnq0o7jSyI3t5lPFNS394FAYu4J5cVMctNYEAFSLaswMW9ezjCi8u0+JXpZPM6bLMV
	 vLXWX1AvTKyFr6gTa1JOt7dVlJaBWLxzbWFYEfnWlXOAcf2lD3VpAxgCw+uNo21qXQ17O
	 wHyltDBc2fc8pBKgk4zcl1iifFd7vhPtZt2cBVSRZBr6XxGwlO7pO4Z9dl+lFkfpjJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DA041F0154B;
	Mon, 21 Dec 2026 16:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871091;
	bh=AAbwZs8OjQMo1MFNYAeYPQVoF6YLhnSwM28n1DNZAl8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aEQFi/XbHyo64nLjYzCZ+2AfgZiQJU6AXbJ2yzM8ffSU/jUjEu7qawJUZEu7OptId
	 IOL4uRvVRvUaGrZsJZaV2ouysSq2Frleiy1r+duBIaI86oFWp1GN+1hjNEz03aC2qt
	 sM7fksNlwyb2laZh0opInOW7XsoBaiWw/4hUx9fxd4Oxvpe7Rh6HP25jNgCeC1Aij5
	 yMLqZXuDlQRayCsJ8uJtkE2CJ2sw3z2jTisldNmzOYZMfBEtCqWmMHr3NWZIu5Ls32
	 +14RAdJzfTWteknhn8PKXKvcNH8hOBRUYLG2Gc2EM97n441p1lA73UKwzoIGbFvoLD
	 KiEw+kflk2G8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2E8C563AE;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:28 +0000
Subject: [PATCH v2 30/30] libceph: advertise SERVER_PACIFIC and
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-30-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=1456;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=xJDvcyOEQ3b3vo7H0e3JumKKkPjRwfzAAA2KJGd2Pz4=;
 b=84ZiKT/yhRNYKfXB9395YqvNovsZQJBVi8mLo5quu3GD357jYq2iMFpMPxRrLJsAk2zjtfl4J
 d+OAY6txH8KAoxtK9ooSSr0Cd79YIBrQ2FO6uEb9j2Q4qs8HVfIU8qF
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


