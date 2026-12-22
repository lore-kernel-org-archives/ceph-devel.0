Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=UTKJbsZPt/+RdM2s3tsIQH6yObvNHA4nm2X3XBc3LZ6kmKuJ7Y6HokRmZGn2NE08lzYg
	 fZjwgAtoJudnZHu9rQo8SbuPkeKo4YDcITBJXZoqHO9dqhx87j+Gzt8bFW8KAI5U4S9Sw
	 fzwQkz0Jipe6jO8FATpVF/APJB123rDVzzsjuNj4uItDih1kyr6IH5cRYZR6IiLR5POf2
	 wjEr+NYBu7HEim9+SkyBIknB7PX2J3Eau5FiB/Opq4PwDEw+/Xv4UUcrgzXENPOHg2vSN
	 vecovkRNzK49YSct9Ph5635cl2ZtwTwbHzINtaY3b+/JsiY5wF5yOrpfQrULlQui3rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	b=aw1FluOLuINXqgJKtx1jfjJkhj8H8i65E8TzKqkWqbyOWkQfyJ5FydWwDvAM5NsCRijC
	 DZdGDaRfpy4QwIUAp3sZO/nbzjM+KkDPjJAY2GgcJpmC+kIABo0p73/OM65gnOY+mvyTU
	 3mfYVQcofK6ZsGgUo1xl/rQ04sMKZVkASycBewr+u0d5xwk/jtFFnS+2Dm80HeGw3fOKH
	 WVnE/N77HfO0E4PaLjoIl2NTqstSRk/G6pcVqZd8Lv5YaBBpga/ozSwT7oBrqGM7AMC/8
	 zdQs4CY/Chk7SNAQkiaBmXenox4GrWbbSi5NVA56sLXZU02GFA7Xki8H/QqBJmamI6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcDW2AzZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E528606C788;
	Tue, 22 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcDW2AzZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955805;
	b=cj6N7cAdQcchCKiZZisAtSIvxXB/LDhgUmx1k92a6SYgXIJcZfOEoBc9I3oeMd/9L4zc
	 ySWAbHtprt19WzWKlBQW5Zmj3x7Qj1D2zyknIEMsU1DuGfNtIX5+HvDZkHOn81pJdKbZL
	 s7sqqLJA0WbxmdZB5yTuDF+KqZRGh3EIQ7aE5h6pOGktP1EwtD6FZuNPVb2/hJYNKu8A9
	 dpJxmMC2ix72boyK3sICOlp5ref97PS78fpZAiUGRaP+HYQdhRd5vs0npsO7HnFXDNdUT
	 PS8+Yw/wBbibq49qJzf8j0W8YJEK0x/Mvs+cFOFluGSz4nz/ecDC8RFrSwzDIKU0Kwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955805;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	b=QlI+/0omKGiWqSPgOPb/uZ8YSPlFcUHf4npfghyjHpGY2+4IuuT8GYULeLmeuCRtQqFC
	 2RcrWzm+IKxBojoS/DlzPzsmwvYPGQvkowG7FyNcm4unstf1olEKOWbh8F2wfie4e05oR
	 oGEGftp1NaukBiI2IxQrvig2RfCX7LDsQkgZdRb8Q29TBlBB/w2yzpaxcmlgkdQCRmzRF
	 6fBJ9+bypzXWXVYB7wN832tIT1MjaHEflH2/8cE7pGWPzXS3wr3F1TrLWoP7seM0QYXES
	 UNTyxzAxU+zhVGVQoQZ0UGKKHcjl94A+4I9djF/o8+nMahUptKeyJOZCQgptV+XXAzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FB291F00AF7;
	Tue, 22 Dec 2026 16:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955805;
	bh=SLq2es/Wnv6o15gFJbE1oq35oVjUjsjZSR3qPT88u7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fcDW2AzZZF6iR3GMT0HNO/xB3Tge9rIQtrhZk9la3LMj7Cm0OzzbC1o9m/qC2Llwa
	 9P5dIUMoKGCYlX+/GuKDA5F0UKls26fsEo+dh7Pe4X4eizi5rd2ZWYspE1U+3zIYAm
	 HdrPAO+5ieLQ9qhg1GlFUxbZDiCsaMit+tq5QxOMeq/gzlq2RUuN7Yt5pJTOubHt1Q
	 3F5ecPoqn5U71BxxMPB70P+HMM/uFLid/FUwvvIHoPrCb8d/m+lG0TI1+035GoMR6U
	 2RBZIre3Qu/N0e07UqWW05jQjG1G7noGOTxl09rVcayra5nw59VAZEP1a4h/Klf/Cn
	 efwu8vZe66bSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D2B7568E6;
	Tue, 22 Dec 2026 16:09:54 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:31 +0000
Subject: [PATCH v3 30/30] libceph: advertise SERVER_PACIFIC and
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-30-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955785; l=1542;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=euFO/nNV+7lTZT+ffMRYJVsgG4KuQ7x86ipox6L+49Q=;
 b=UBTXiUdn31UDkynj2+O+XftzmJleLlspP89RDoV5ZwhaGoaVfwuzddKv8HSs5UvsfIL24vwyc
 UxifUpeHuF8AozTue+bF3Rb9FKk2wf8MSpRG04M7CFfqIX0R8yafj9w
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


