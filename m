Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057680;
	b=PSlXYIqN99t7Nf+4RWWXDRa5RhOd8JFHimfbypYG1Te6UWIzzQxBSB5LvZ+1phCfIL0x
	 I+DxeaqrPKag/acm69zWv8aZthjkVXszLu9IQ95NRcFFeAJfXVyUSlqPw+6CLfyxTzUN2
	 dNU9X+AzcBJ7Iilrne1kwTFoYue5Q93xpcMphjyme+c1sc9NPtivLQzlyxeR63ixxZgWm
	 zWJV1/fQ8sEMOTHGfdlcaQmtbkeU0vpcKIpTcHAIYq+k2ThZqgbcSjc587ZN1QmTMl44l
	 7yjUw7obAiyfuid9ygNbjha5jqWi1oeOIVJAEhAKQjAV5/OOLmCH/k3wGuHR5thVeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057680;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dFmE5sWWq5W68WMiznxpJULQc/V0LBUujxISXwuYs1A=;
	b=ggySttzf3mqwc3fb4DK2r+2TWp/KTxalNSs6L0GhBTM0VbpuL1wOwYNAS01Vlt6ZkLYX
	 tYbRsKXPXVD6BwNagfL9xvQDNq9trcxuyT98Hcg+wFyvYpDllm8lU5KdOAJLEwKesIYKT
	 iGhdPYtxQG7lTydU0ixtC1cThgU/5+bdsH3EwUpyKhbsGBgErOVwehITp79Z8/EEXOOhT
	 NWdzGhuAh2TCYYU2AJNJBU/rc4s3xZ0bUTtxCUTLlcCzMbYenxPRGW2lzUmjHN/qfVsZ2
	 F/pyC2CgTKNYxuKVEwuYGYK+vDmWupZgz4omrhMFYw5kIQY2x3BFSfxb4OfIwUv3ERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cL66bJeA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="eQ+N/EiM";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16906606A320
	for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 16:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16906606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cL66bJeA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eQ+N/EiM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796057679;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dFmE5sWWq5W68WMiznxpJULQc/V0LBUujxISXwuYs1A=;
	b=cL66bJeA8sdymSQOKKFu5+FF84yVX3esrhPMZs7keL52AB3EiqZvj2OpeUubr1M1CVbAde
	4H1xnyRZF8qmtRomYv3f818cDL4J+PoVHrUfQ1Ykt30/lRuGAvicMevF2hsB99Obk13aSj
	hKrfPb75ZTkZxQNQrPEQ5uCoteO5w8Q=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-FwoIwCWbPQCl2Zbihk8NXw-1; Mon, 30 Nov 2026 16:54:36 +0000
X-MC-Unique: FwoIwCWbPQCl2Zbihk8NXw-1
X-Mimecast-MFC-AGG-ID: FwoIwCWbPQCl2Zbihk8NXw_1796057675
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c508f61e492so769746666b.2
        for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796057675; x=1796662475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFmE5sWWq5W68WMiznxpJULQc/V0LBUujxISXwuYs1A=;
        b=eQ+N/EiMGMmsqJfokfnSv+LNpC9CDoxhofJrQ6KIUmoTgKmzWrO3Zb56P/dzvl+k4l
         NhMPB25ivjobZs8zFFKJgCPGGanYuUu4PVHDs5Nm55Zo0zTMFihNuISFP4frfXMf5Iq2
         Tx0RIpbTmxZgRL+/Fg9N6fLTFFv+6xeEuQE0ACgSnLH6TzYU0z/lDaDyGMoXTyM9VE2c
         /ejaedqCZ3unKKsCzpAhk/InFCH5IE1TmvvIs8x8/QtZFXi9tlkTluP01wTYMGHENNjY
         fsfy5WmKNKNh1tC8kDS+PDI2J6BLXzdOCDk0Z383exDL4Wr1ZQPOyej47qu2jNA2f5sk
         6QOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057675; x=1796662475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFmE5sWWq5W68WMiznxpJULQc/V0LBUujxISXwuYs1A=;
        b=Sztkxmr8rrpFO11SHdHll6WRqv0zVC/rHmeefd1YThHg+MDDyOjpJAg+VzFBuFacFZ
         PK+JFlKJqzfFbPohrBq9t8uvBTmqP8ZTKazRdhq20TSXW/BQ3rS1f8EoylbWNSL9VSZI
         Y4rt6l2PjWvHBEcw38HPrwRF7RUcl1W1/BpYCwOjS3fXyi7Q7QkdwbwnnbIn1X+vZb/E
         vnvD6pMgAQcvsfO0ADfKL/Df/0JO2QdlITEHMhsuQxJW1ngrUokze65DcJxuVsEZcFPU
         4A8C/Qf3P3LHy65HDrh4DV2E6IA73wzdlKUzfMpWeATy42son8OBlrGr66tDgTPyoiD3
         jBiA==
X-Forwarded-Encrypted: i=1; AL+hErGnhNfDL2rxKLTlWkiPyxJBfiD32PKAT3jo3QdWVaotby8WyvZkckymFZiIi9OT19S7ZbjwmTDBxpkR@vger.kernel.org
X-Gm-Message-State: APuU4Z+TFWBUdKGbVQdgrlaa3lhkuVRikYoV8RhN9JYOGOHY3XjOUkkW
	G8NQSp+yJqI+PLWSLBr+6H2pPy246jVUsfaZVgDzKBW+HTE7IeRxYxJBgkNoBTXjsJukvswgY/G
	qh+lSurTMtv8xL2nAmKy/d5ptOuXybDHmpNxKDIXLbmNs/DEX3WC4lcIfWkhIxWU=
X-Gm-Gg: AZFdTZdAsYVE7BiJDlFjg1VHuVDSBdE+z3UfB4lnJXJ0Bpm7xEnNHl6lI4Wk+sBVME9
	zKrjeTYD7IbHnJCeZn38w4gDXQXGUOt5oNl6SZdmJJIdqusrP+Z0zRhZbEpuNz6GBXLUjZycsD8
	TGXQZuBFnmKUqiATkJ/5STSgkygMYjcePdqh53tjW17egNYe7coYWjEuKouRrejVo8s5G7T84lG
	MfAgInFgpx4YEBzxx+OwXy9du9ZSREPlJwnJs9nvTj1k/ntJg2l2FkPIDzatmb5bS3MtEpx8zMP
	KiIgcq9/lI2jtT9/7xgjxCKo0L251dufqQECSyt7ZS5cCeP5mTuMexYGE/Dt/JDJsga/VQvv4w5
	1wAIAVzv200pV2tY7YYzaYlW8Y7wsrbqo+2+w64ND8gMsATJlEmTL0aOHF+62ZlBJuB6yGnz/w8
	qxD7blglQm2hHDhfn1W+FOVc6BOj89b+1I8TE25O0zozA4lVj7q6J6rF/aVfgyMtK/zGF8G8BUZ
	SsmRe3agiTHEhmFgpmxdGYuqYvLzrGWN/MF98fdbMTmXh6QRNAT
X-Received: by 2002:a17:907:9411:b0:c40:d920:747c with SMTP id a640c23a62f3a-c513a47d409mr2667778366b.7.1796057675376;
        Mon, 30 Nov 2026 08:54:35 -0800 (PST)
X-Received: by 2002:a17:907:9411:b0:c40:d920:747c with SMTP id a640c23a62f3a-c513a47d409mr2667776566b.7.1796057675008;
        Mon, 30 Nov 2026 08:54:35 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1230873466b.6.2026.11.30.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:54:34 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anthony D'Atri <anthony.datri@gmail.com>
Subject: Re: [PATCH v2 0/2] ceph: serialize O_APPEND writes across clients
Date: Mon, 30 Nov 2026 16:54:33 +0000
Message-Id: <20261130165433.97991-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126-ceph-append-excl-v2-0-e8707d123d77@clyso.com>
References: <20261126-ceph-append-excl-v2-0-e8707d123d77@clyso.com>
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

Hi Xiubo,

Thanks for adding the fallback when the auth MDS doesn't support
APPEND_EXCL.

In patch 1, if allocation of a size-bearing cap flush fails,
__send_cap() advances the ticket without queuing the update. A later
cap release can then reach the MDS before the size update, so the
next appender can get the old EOF. Please keep the release behind the
size update on allocation failure too.

In patch 2, if the MDS revokes Fx before the waiting appender takes
its references, try_flush_caps() and flush replay can acknowledge the
revoke even though ceph_check_caps() would preserve the reserved turn.
The appender then has to request another turn. Please make both flush
paths honor the reservation while still allowing the appender to yield.

Requiring Fx can also make the appender wait when Fw is already
available. If EOF advances during that wait, the write can exceed
RLIMIT_FSIZE because the VFS check used the old offset. The old EOF
adjustment had the same omission. Please enforce the VFS write limits
against the final append position and count before submitting the write.

Thanks,
Alex
