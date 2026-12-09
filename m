Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776338;
	b=fZel5S4DnOr+v9MGvSiPDpR4pL5X9/FElPWpGamHOVj+WE1KyV1i67nUFhk4mNBk3CSG
	 YH6vhzKVTSoEzMtO+b1DRlZ4shKPF/L1ku/OJ2n0vMbQJIoIJQEhX/ZL7ifVpDL6PdBYj
	 Al3td7MDDm9wR+WNGU3Te/+VsLlpcYKfIQIGWvGJUFpx81uHhIlBhkUjVXr8+PFomMAR5
	 FbpHsPjVGvqfElAI5iMSDUI4/GpzrN+Ez3ekS2a4sQlo65sf2PajdPthbBEwWavMNkEEl
	 rAfW8JlU5NkKPTQkFdw6WKPBDIMOzLUOkXZ7OyUz/oMAg2d6YtkrGvgX/hSVR/lO4+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
	b=ouWHBCHx0oXHeQiWH0LKA1EurU9HAF5LCvWSHN+jevej534ISKKtufS44ycc0eDhlZfZ
	 jdsqc9FnDtj/rBQic9LWHfOIo1UP+vGm5DIT8ir4uuniG5chd4YnfMeKcPktrFVp6Hwib
	 SzTdD2d8h1UyquigEr3CJ19witFzmFtWq1+tnI4Ylt5W10BaQK60VzbcJSNeVgX3VUk8o
	 ZKKtOjbRf0wD/7gWZrG/Hs8Jfjc+tRKjOj/034EBmFM5OBtvjIBarWAIW/Wa6fwYqOUD4
	 2bNkhhs/sXfsm5ZFbdK7U21/C+jOYBQPr6Inliao/VQzY3wySUAh6oB1mTcmSiD0OGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="hgH/iCNt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABDF606A32D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hgH/iCNt
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso35090966b.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776336; cv=none;
        d=google.com; s=arc-20260327;
        b=WqVfi/zx20PnNjRdoxO1MGWS+p7Q+fQKt5knfyBsdpTf0go/tkzGfQ+/ZkFCPIbodL
         d81SHs3wQl+j2Vuzy08aPW/fkUeGWvTm2pLY8ubn6c83axOOYMt7lahswCPHXR49fOKh
         IC6PkLFUOSvvDvff6M7zRqSFVvcjH02j7k6oke0qPVRH3TdCoyxK3A1Zl3Hmp/soVpmh
         acxeQ9JRdI8IwL95P0T9X7SMEMiVG2I+7EzQXohaIEJhxO9jt0ah1Gem6qWoIFoiQm5O
         zxRdCkfkWOKFRgs/tvJNdLtvncRqOpBzyptUoOlAjZgIxB8FQQ5FEXHpLS55XrZxJj0O
         GbCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        fh=slVwt1fPOh+YHuxqQO5lQCmkL+wontSFDGhk0ZKmdtA=;
        b=KKuFEVf/qrs6smGaOQnW4L5Ez1PasYgX7vT/Q1XaAcIstBx7un4ORrgSe/mrE6ANyE
         5M0DGOZJ9/KDyI8DDWKqamehf0Njb8sK+VH+ilv10oJAfeEOn0svIamCU8MWtlODYAbt
         wK03npxZ+jZyyGmvYhejlJS6OPEmQXQT9ZIMelKNl4dXis4h5fPWiHI4rPv+B89sYBs5
         +6WnG/zMhPCXuJWwMUMo+loOFOp5ArGDtEWl/I/fakHBxV+Dp+g+GuXQM/qPYpfeg8un
         oeS8PtHXJEmBBG5P4Zx7aYt9S58X8DfJXAQ3bU2D8kNmrkWJoVHGWh7fLA+sBsJ3qceb
         F24A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776336; x=1797381136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=hgH/iCNt9xZw8qmkAoBoWf39Xjlf3ULHtA4JxUWm0KbwZQzaNjzf5+RPwKNyacms52
         1JFcf9R9hRRh5s3MGPPEALL4lCGrtm8HJmwxiUTEbNU1+DQ9LtRdUqhWK4djjKkgDDvG
         G744sANHGaQDGPluWLVTw/8OyBC4+amHgKB02Bew2d73fmYbYMcLu+Ekdub1ZxiBnlXX
         JCA/ZUDD1phvkUZY039pnfYWJFeGNmYvseHTWTVvrKE2myHu1/KUm0O9fkKl+RczRvZu
         dx6cxCCTkoHw0XVhJqZAB/lqL5DTD6QHHxrdTF/ArcEM3k81jjo0rTjDBP6pN5SzET7w
         xAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776336; x=1797381136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=d9wU9nLPWL7umm5VeaB5fhIeHqzvfkY0fP5hThLmKcjCiM2IGoWItpNGhpYF2k7GmS
         56i1aMS+7I3nlrctWcIdb31bJrnWB4CI/ZhoLjONiwRLTIC0ep8eCNRp3vqzZ0eF7DFA
         PVDknLpWOP8g3jS3FeubZ8YZLniP/lQmq3okSTy4Pf9bHduY7eLgqtz/bu4Rd3Els/0C
         48dYGz2nlQuUvCEL2OWQ19Bab+7JAak1Tf8GxIeYhGu06xRcWX64ulpwWwSF+bAXlw4L
         FAYHZW4aFPyiXKCEWPi45+J6u8c+TYvwG1IDF0Mi9LWOOrNKNYdNYjqnt3b5k+BWLEd+
         Q+gw==
X-Forwarded-Encrypted: i=1; AL+hErEoHf2yqI0yM8ospj4xJOtSHuGdPMQd2K/xboXyh95KMTqKrxsPHeib/GOre7TPt0/tKUillRt+Xtpi@vger.kernel.org
X-Gm-Message-State: APuU4Z9gVqEUwbcxazIjrN860MvUpm8bigz+OEj/7oqA1NJlD8eJ8jEn
	cVcO1KrGhc9luQCAnFf3QMsHynKPXhY2TUnD386M5n7bxQ91CVWv++bzg6haPjoeB1w9SAaP15N
	E6wfxr7/hAlk323OCdkUsHgpT1ht1/rDHpwt/la1RXw==
X-Gm-Gg: AZFdTZffcy8/WdR7feAmbpj5i2kpSXD5M9gdy+GTz4Mp1RsU3E/Zpi4CNFw4IZ60Qz+
	aRe1OpFgjDnbj3cp2cvQUd6eUMiBBYzmlskYhSjrf6Do2D78KHuHOmvgMqUmfLYpzzjlUGqAbgV
	sr6oSiI+n9lIBQ+m0cLUCCl/h9tXnt/MeS8tu8anKmWfs+lSDe0EyLvhdkNYsXAwZQe3VZxiRRa
	l83LIrX58KlREygTE1ZmnzOykfCBjwe0/74E4/K9FrXwm8BsKDKjVGGI2EZcysw/aXKyBdMbT9z
	0xvxN11bsjZP+jowbQAe0Rb12YFSblEsik4Ag1fxfl0206HGfsi+MDmSN5ktg+/40Z6VQS7NNMx
	+H7pPEL5pfd7KVf96p15QlnwYUDfQpf6tCeq548KuAIXL2aIIvfpdjz0yFPFV+wAByApABTy3/R
	A2xiKAW0onFw2PsGkS9pBwJdizf4w=
X-Received: by 2002:a17:906:7314:b0:c55:7292:d6e5 with SMTP id
 a640c23a62f3a-c55966f8529mr71723566b.46.1796776336596; Tue, 08 Dec 2026
 16:32:16 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:32:05 +0100
X-Gm-Features: Aa3M54r_lNN9yOaHw6MMD577MXQSYlN0k_iwYlF1diB4fdXG5jwcqzpaF6n3RCE
Message-ID: <CAOJNxRLwQk5W9FxovKaKkjUu-c_VVt4UikUfbzy1tGB60QKD=Q@mail.gmail.com>
Subject: Re: [PATCH 7/8] libceph: revoke a request's reply before unlinking it
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> For a sparse read the connection's
> worker looks the request up at each op of the reply
> (prep_next_sparse_read()); it doesn't find it, fails the connection with
> -EBADR, and the session is reset with every request on it sent again.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 4, 5
and 6 (only this one missing) logged 174 (1-byte writes) and 202
(64-byte writes) "socket error on read" faults with no errno per 2
minute run.  They aren't the injected resets, which log -ECONNRESET or
-EPIPE, and there were no garbage tags, so they aren't patch 4's either;
each one reset the session.  With the whole series: 0 and 0.

I also checked the lock order this adds (osdc->lock -> osd->lock ->
con->mutex): get_reply() already takes them in that order, and lockdep
stayed quiet in all the runs.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
