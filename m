Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341914;
	b=SAUNmP2B3hTxYrMuiQReh9p1JJn+5p0h3M0ICH+lJdYSS6GTt/w8ErkxhTat4O0dE7gy
	 ZRxELt/aOpanwwvZzlUoHXKaJCjk32AQqiWXgBdf6W246eku0BbU56wnGKQmeMDT/mEeW
	 2Gw+YTQvyrTFxdlejqzdSw29RN8NZJ6MtXPYWyGdeRbmhnQ99ILkVhVMeqrYWXreoKU36
	 g/22Ri+IDQhjGF7L6lKSvWGM1mnfWbKLNB3uyG36Bq4FMhNTpquBjpTK8nR1YWpWwZiH5
	 DSnkPJKVm8kZJ6TN2Z9uj/eQe2pSzjMXjk7wUtPqpOUOfC/4jNxLm1EOmhiRB4GazMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341914;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=enSro1qjxHtHy8Q6xyDE8Tpimybet4qIo2rgvFZvIOO+TKYczx1xtW5Zr5pZYpX0MUFa
	 jm3gGaA91u2wcrw5v+kRotW9sAAwdQYAZrKQD3hgHydyODGIWAgTOZJqaUpn5R0R1ocDu
	 TJerYA9oY3zph1+mKlkBahMMrZxzNFGI59OFL79XRRQACg0Ks5LlAK1ur8T7b42bQc0jN
	 pD7eNgen5+UKMGTI1YL1nfhTkLpnzn5LL2y+w6wsqnPSStQlNOy9Mw/KGKnlbgdrJfBwe
	 3aG+a1kdCuJdxZDCNHZY/Xr619WcT2G+j92eGl30PGI5aMvWYQ1866+qhJ3PtfXp+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YDXxR3UC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFB4606A32E
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EFB4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YDXxR3UC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=YDXxR3UCFxmVIFCCsZcKP7w3DCEWtvnyrF//mXKlJx/y/9/zRy7l1siAmcQJqkb60LUbJ/
	AM2XoDwTcs4qIZhi0+KkFAgFbbsW4s3olr3E7fbz5nUQKJBl4nWp2KJjvtb7ZbMNOA8BPJ
	CwyXEk1IThrggIslSGNTHpwRYoIQE2A=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-641-QMbvO5pKOJO3QXdy55knvg-1; Tue, 15 Dec 2026 13:38:29 +0000
X-MC-Unique: QMbvO5pKOJO3QXdy55knvg-1
X-Mimecast-MFC-AGG-ID: QMbvO5pKOJO3QXdy55knvg_1797341909
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d5f78210so14156896d6.2
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341909; x=1797946709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=Q30AFxa8TFWkEFq+VAMP2qkb+86g7rQH9ije6TMBHiHbkA2LTPZxTpPwxwzM2vFy93
         oXr00cp95lEXEvj0T+IBNwjcXY+deCdf2mzTtDrwrl9gPIvdgfM79KOCkj8Q2UG/VHfY
         QxAOYwKu4+4eLlwFm8U3F3udCGu6FaeE89QdFgCel+qUOr4ZD3o1fh87uRWmuXEynecy
         te3sbKruL0j5mwNxe5P3hpNoh6cvyIxxXU9X48LdrDalUQMlMhMjXEUer49qBrVEvruQ
         HKAW8/ptP/43CFDWRvtooVCUUaffSHtBJuXyQKsQhIDRfxlLEDk1KlmRmFS+HtY5oQEp
         6Cdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341909; x=1797946709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=is3p9JKU3qGBbPBotf8qp8iPE6Mu+keBrVPTzv5ULck2W4sheyIGmZJ7Fr9QdoPRTB
         uy/2vpl/EFu8lCxJ95w/2UVFkY6rIdkN6UKvQFPfAlhblZJpGOdjhMGhARraeD0f04Tg
         jnJZSgj9ZKuF4Qe8AWpji34RnC8YGob7dUsZ5+6CFC1nCChsEvAdplT0/uISHxxwN99r
         zNvHC6d6cboq1qhlHxbu5KQBfxQW56DVQ0QRM0gzgg/5MjnnXsQZA1kec/UCa6qkoqDo
         Jz7AFlNUUN0JKAlb9oXYubdWnAk7X+cv2zHcPtwqr7t9UP6X4WwcaDIF/kyegqXaXRO9
         BGmA==
X-Forwarded-Encrypted: i=1; AL+hErEy3SFO3667NN6LPxRLKhh3cE6GTdI/8XL9QeCE6enN4kjZKCQi7NQBQLcUwWVIiwgAXAew4w/LObM1@vger.kernel.org
X-Gm-Message-State: AB4q+uEqFQ0T3lJslyCQQ0vI65FS0WgCvPT8BOJkVAdHrMf7vH6lZv6Q
	DGdC9X/Db/MTK0wCiTAdYV/rbdlFN3k/KuhrVAhKLew1/jUXdG3ukZjN75HRiEEj1BmSUU0jicF
	OH0oK9l2WfKqmjOkjZWy2XVuZksTciQYlrASoXp0pkWks/b824JGYxlThUcrvy2Q=
X-Gm-Gg: AZFdTZfVfH0QUkk9rnf34pESFF49GjQfBzrvr1GZxU/ZG7VzQEYhjO9kOY6NpNTJ15T
	+oqLOxr2jkD49Q6j3urSK1Gnz84BkiZQorTg52V7+zZrA9uy+9LnUpaFiHc4y0kP21IQfqrS1Ie
	1FVosD52gG2j+cseor/szTitT9Yh/+UyG1Yb8+N3HqKlBX/YYRu8IsCpGp5+CtYZ7CBNMOfMvx9
	G0f3PCskOLuDVNI/olMNHJDcmyup8UBMsM7l3yo1Las17LfPmSQoV9SJno8A2Zo3Mer1FISuglC
	k6Vf8vC1YMRy7fU+H9nBunDNOyqlSb6fXV22yN2As/NlgFYxty9ki8jZxtcTVyfm4Y1BvQRMK+v
	hkR2eas4AuxnVg8R+Y8Tmy89g3dLI6TObiKzlBAzswOOG3jt3Zt+JUZy1WPX17/0B6W5bq5WvSt
	k+7OUtH7V2oUqPgoqtR8A5kLDwpM1CVaVdTUzjT4VFUFja+kOvu+t+Ej5/O4i4SyCKTuUNtPxCU
	FPey6QhPVfAvlVhAe/xIVyiWpcDyOuVKeoAkdxMbruq/RF1yn6x
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377581cf.43.1797341908945;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377091cf.43.1797341908355;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56032f6bf1fsm12027201cf.0.2026.12.15.05.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Jason Dillaman <dillaman@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: validate striping parameters read from the image header
Date: Tue, 15 Dec 2026 13:38:25 +0000
Message-Id: <20261215133825.3656398-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
References: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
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

Hi Zijie,

Checking the stripe unit and count before narrowing them to u32 makes
sense. This also preserves the default layout when either value is zero.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
