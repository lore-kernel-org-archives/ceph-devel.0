Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342710;
	b=JoG8d9s7AInDP8jDsAcXsJJZS3UGK/L0QLQOgq1jGEvttg6Yx6zv/XQuQ3LhUXOIqJj1
	 W7C26EkiS9PS7nwDYNrfT5DHj7CHMGSdTBhOtiT0CL1nVYH9R6BnhSYBUcgHTnDok9a2Q
	 Q34YXJUDoAFMiQzGtTNSnXsvEXH6jcdd30HhHFHDJukiDLmY9AVGmH/mrx3xxtryZd4ya
	 Coxr8a29pjjjq+nTO0zOpLQe4E8oLvReQhAu0PZuqXqUy+QMFFyqxyyq3kyQN2GnfJRMY
	 9qwtHbEO8K7qubk1o3ux2otmTDvOuPfdWx3pfjugAPNy2A5gZLSz+zpcMMmHi2RvKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342710;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=vUsdvEwLebN8JsRSmFoPcfrjOi64gPWbC/FNKkSIwehze9nnPPeULodfWK1FRROJW+kY
	 NKPy5FG6tsGlqgG+ETv7POTZMiLoZX9tRvJkYJFfAX+KReGvcE7/FFT1ea8mAArtgN36K
	 Op50VJVTgudBWO0N4qHxTdSTxdLTSN2tjBaqyM6lmXc/WJ2k8NcWXUFJIanbpRcUy6NM0
	 x/8YJX33E8F5nLOXcwTfWFZJY175cfe9deBjXVjRT7BahDgKaMUplLXcwcmEs3su13maB
	 qY47T4rDgpSifrF8azqczXKvGuyjb6ZKYDGvUFvb6XjbTEtcHi/se4sWHRNzuq3wdLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FGyaI3Ov;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e/cYeCHo";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1A9606A32E
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1A9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FGyaI3Ov;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e/cYeCHo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=FGyaI3OvlqWFAzOwlcNJnqOJkKQFWawnUpMuRg/nBiANGHtj4/6MKfwB4z24F+1v1gxLRC
	D4Ujjh9Q9Qy2+k3bleiU0MpwbPVoKt2qJaV6QX1Ev2kbtKp1MsEivWCDSbpHx6mx2kIp/n
	L/lFi83qwBjM+4DW3u5rAyhChAOmJS8=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-HHk8SDL_Mdyi_yf8usN2CQ-1; Tue, 15 Dec 2026 13:51:47 +0000
X-MC-Unique: HHk8SDL_Mdyi_yf8usN2CQ-1
X-Mimecast-MFC-AGG-ID: HHk8SDL_Mdyi_yf8usN2CQ_1797342706
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55ca99608aso63342866b.1
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342706; x=1797947506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=e/cYeCHoblJ6QwEcoBUYKc0gClJUDaU3kTQpX3ZrOc93xxt6QuvfRCo9lMCNQlbcK7
         hDSz8zuZcnxHkIrGbW8BoNxZKjcS20xI4RRyR2wueU793zlqadXLyPMXlJjeU0BbmsEf
         YVc35msmbHCsr3nxkAZIcQMvVKvHFkzeZtz8tITw9VNVbpEaU/TWuENPHqR3Cqbq/Lpn
         GKu1ttXXX1JaFKeXPFWaploMODFi+IOsHHuW8gBw2MQOV7PrbIbDux8RLo848Il7L1tY
         ATlfDsvbvBFbYQHsD9jq9s9Xd76Hg6txLv3SFrqRbyVB2Mh/615hKYhZdfb1Uqr18Zeu
         pHOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342706; x=1797947506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=xdFv5MR5iiDMZXdsGtWGl2VGWQ+lUO5TMqIt0Ge1YFb8h6PRrcFJQnd8uR2KUjrOnS
         +b+xlwKh1fDRQZe6xSYIf9RqUPa65cot8CWZhk20L4/vWg0MSR4u2jqpP7iCVui9HIKe
         wAeTLsvIO+hXbMMmj2g85d05quEhN8qtIOJ/oqgUMJsC/ITescnHyR9eUdcFhIs5K4hf
         uxcz/0zEYVHLKly6bzsHnllTuJwDeEcmuP9O9gctFKOyydmIN/gXcdqqA1SY8vRK+epJ
         /SfcnSMU0/kQj4RUPUAOj8IXFlqju2UV0NEeXJ9UxdViupxgEDQ6Z858iWMtRa39A3Vx
         Y7AQ==
X-Forwarded-Encrypted: i=1; AL+hErHNHiaD7otun5WZgbWgF9UuaOo9X4YsFIxBJcOelVVygOEaIZgLtdUjpKdupFKm24vQgDaKPufyjB7w@vger.kernel.org
X-Gm-Message-State: APuU4Z9UFw0dd3MSYVmkDMyzXztzSMTLzyxeQQV5GkCj9JteOpNDuCeD
	qiVUGHSoI7M4QlQyZnPpoweLF+Vz7B7AeSihD25EmsFk/THpzKTmnwjXlMesA/t3DwD+2Y0JzGs
	tApw4Lufz/0oy7UDZCF8MntJTIgsuN6PSiTgYxs4jg77DCD/wX0Wmg1seBaqkwUU=
X-Gm-Gg: AZFdTZc22pM9qSRbSMdDBYGlm7AF/Z58sO01BxHMSsmgXoQO/P9fdXYpK28bFj0jYId
	oFuicC4m6F6faIWF6Gdbp907YJNrfUTisKbdXhyYw79/mwh1dGQrxXbau+w5ipsT1ywlK+RdX/5
	RI21DjeVJWvnpWPzJOqHzppCZpw+5e8ornBDGDc2YjaoBXR85DoOxbQeZ+A0YW9c2DvK2Kfub+W
	4HptFVSoFERS/uAr/sGRZErL1u5uH6yMFQfvzAmXBI+e9UfzRjgpAfbxItkl0PrLef5Or1ZKkMG
	+eftRRDzcehFd7bf7s1UhCiWFecCfIH+XrVkoG14UXBbFYlal+BCAw7dLLsEiurJ9TXdMBxXVjS
	tJNkOGmTpXHb+MvckvOi/tTEznkD+iwvK0xNl52QfktZ94o2VyQMRWMk8I913ahxGuh0F+re3Ki
	rtJkd8mLUl7mCjvWKXVL14+MgPocKwOvFT+toQ3WY6YACporkQgpgrM/1uEJAAOu1sqqMDRr0Gz
	zdChZIcZ6Q7Q5LmUAtmre4frrPFhdgq6dJMB9/a/R56GgW3aCX8
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689667366b.46.1797342705971;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689663766b.46.1797342705484;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm64411766b.18.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Tue, 15 Dec 2026 13:51:43 +0000
Message-Id: <20261215135143.3661608-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

Hi Aditya,

The pagelist pages are private message buffers, so they don't need
page-cache spreading. Converting both allocation sites leaves no
other callers of __page_cache_alloc().

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
