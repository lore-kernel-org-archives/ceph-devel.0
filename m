Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267910;
	b=uC7bjhLmKVhA2zEXpzEO77cCjQvmRi91OGUZL17jo4ixoLhVmGx1vtGLd15yeQc/wICr
	 cXHBNr1J5UjUlm8SZLOVeaOgR00Bciu3Yhr8kLvm456Y2Dx+YopGG6YDNSu2m5xjVaLSB
	 Lt756ab8TqQoeKLYz4Y2Ye7ZGIGX38q4AzYLSqSfpe3lw8DNgalFq8lz2LjRSC/Uq2yRc
	 I7bb8OaRmI7c4aNh+n8DnICaG3cfRaqLhiebyVou4G97HZVnEGeolcSb2MsBobVAFGo80
	 QxrEOhI4jkSQOY1iye59xNxfX8PlHeT4S3JfPuwWgD0r4XxDhrYR+z3NHRLzqL9+FUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267910;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Q9KOqvK1smwt9zVNwXBVWFCeR6PbuhYb+V9Mz+HatDo=;
	b=1BdgQ0nyIQAJfavSGhkX7BWGjhtq1lz2yhXC7dWsRJhBkU+vFGhd/+Su4oUvJl2MVSRZ
	 1df0hFMonH+KaF/n+hYmh6NjzqvZjA5jBuOmqoKZFYFaOh8zLCeXAnXIW2pW1Xej68KCJ
	 TIpACNNiire/nSdBv5IDFvM6I4auA8j+U2jx21kldIxmG7nwKLurzsgNbFctj8r062dwG
	 VJIVDIcXqfIzLPQDF/CYdWBv1rP7AP0NqVtwYURsZTgJChZzms70sNGepXABuqMO3TAKC
	 ATcMDIbuB9i1fbYql1HyTmQnXhtle6hWQcaqu6envi1qgYoJCMTeSrVI2c4EYH5+yaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F1606A684;
	Thu,  3 Dec 2026 03:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50F1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jg0FW2jRCznVpG;
	Thu, 03 Dec 2026 11:18:23 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH v3] ceph: add compression_hint mount option
Date: Thu,  3 Dec 2026 11:18:23 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1796217882.6B101C19.000.4jfdlZ0S7vz23nQ@fangwg01>
References: <1796217882.6B101C19.000.4jfdlZ0S7vz23nQ@fangwg01>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Thu, 03 Dec 2026 11:18:23 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B10DF7F.000 by FangMail milter!
X-FangMail-Envelope: 1796267903/4jg0FW2jRCznVpG/6B10DF7F.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796267903.6B10DF7F.000
X-FangMail-Outinfo: 1796267903/6B10DF7F.000/4jg0FW2jRCznVpG/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796267903.6B10DF7F.000.4jg0FW2jRCznVpG@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B10DF7F.000/4jg0FW2jRCznVpG

Hi Alex,

Thanks for the thorough review and catching both issues.

For v4, I split this into a 2-patch series:
1. Zero req->r_ops in ceph_osdc_alloc_request() (and clear
   op->extent.sparse_ext after kfree() in osd_req_op_data_release()) so
   every op slot starts with opcode 0 and is safe to release on any
   constructor or early error path.
2. Always place CEPH_OSD_OP_SETALLOCHINT after WRITE (including on the
   initial (1, -1ULL) sentinel) so SETALLOCHINT never creates an object
   before WRITE evaluates its truncate fields on either classic OSDs or
   Crimson/BlueStore, while classic OSDs still lower set_alloc_hint
   before buffer writes in PGTransaction.

I'll send v4 shortly.

Thanks,
Daolong
