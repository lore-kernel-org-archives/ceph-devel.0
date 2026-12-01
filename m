Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092811;
	b=Uu9Hp7FLU46gOk8reXDgwm0qUMrhbPvHaiFwMYfQx7zN26wiZBjmJhxVVJcc8tn+TgOK
	 PsVVUHaKHgmSK8Q3y3wYCzT2oqrEwofDIAeTjM3FvHxyjM0trfKDXfl3hxNVB5K03GYzD
	 T6Mspim1umvdBgxOCA5gyADi4wb/Ijq3yhwG4gDH/7Za657RGPSIybA9PPgYFsBtRVl3v
	 70fK6Sg741iuR2VhrgCOqjn9ibp3oiPY9WD+yZs6mnOYZ8Lm3i5aUb+t7xkJLVVkUuqNR
	 /HT0oYTzOUNG0Tr7iHX2aqHdsKDn5TGyLBKNjSgRt7EnsiIPKqePIZ3J4+7IDi8XwTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092811;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=EQ/FQg222hg8NomX9fuW0XlmzCJFjPOOH26Vh2/5MRc=;
	b=aJx8APfuM0EM1izK3U1MKwBIi4DAkeh9OAkt0qjuOfrg6YL+RLhVX23S7U4hMJNTeQJa
	 xPDLuneIPM7qsuM0R4NlAbSO4/ceDZiC48z0ON4GVdGSdPfA9FRyLmtGLB2YoBsrjZZEd
	 orz55shvUTDGp2oNRAyUSPBmOvg3vNEg/0oMWSGE43lKtBuEuf8ctKVt7t8pHnRaZOIm0
	 SjaqFSNUd2LLMgxUS/+tX26B0+cSW09h5lN30u6+kDuQblIbZv/GXuzBSxP+2HNg0cR7A
	 zFLB/EfT6z6O/YVmG9a8yoMBBkY2v1XjGScmlt1AupPOuPI69p08qtrqJSaNMffXk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF777606A31A;
	Tue,  1 Dec 2026 02:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF777606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jdlVF6qSqzdPx;
	Tue, 01 Dec 2026 10:40:05 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH v2] ceph: add compression_hint mount option
Date: Tue,  1 Dec 2026 10:40:05 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1796052119.6B0D9496.002.4jdSRq4DN3z4SLYQN@fangwg02>
References: <1796052119.6B0D9496.002.4jdSRq4DN3z4SLYQN@fangwg02>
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
X-SOURCE-IP: 221.226.109.28 unknown Tue, 01 Dec 2026 10:40:06 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B0E3385.004 by FangMail milter!
X-FangMail-Envelope: 1796092806/4jdlVF6qSqzdPx/6B0E3385.004/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796092806.6B0E3385.004
X-FangMail-Outinfo: 1796092806/6B0E3385.004/4jdlVF6qSqzdPx/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796092806.6B0E3385.004.4jdlVF6qSqzdPx@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0E3385.004/4jdlVF6qSqzdPx

Hi Alex,

Good catch, thanks for pointing that out.

I've updated the patch for v3 so that whenever a write carries an active
truncate sequence (i.e. truncate_seq != 0 and not the initial (1, -1ULL)
pair), SETALLOCHINT is placed after the WRITE op(s) instead of before
them. That way SETALLOCHINT cannot create an absent object (or clear a
whiteout) before WRITE evaluates its truncate sequence, preserving the
missing-object behavior. On classic OSDs, PGTransaction still lowers
set_alloc_hint before buffer writes, so the compression hint continues
to apply on the first write.

I've also rebased onto the latest ceph-client/testing and will send v3
shortly.

Thanks,
Daolong
