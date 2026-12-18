Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616261;
	b=ic/7rolcO3HQse6XRDTEOa2TFM8SOqH6BYSUfIG9cPvGQYGcxH8v2QNILR/rnGWNkxWL
	 Ljz9NuGF2RAaW04SECbMO4IXCzfXUI++NAPQnoFGIm3N+U2ly0aOHaDFvYHYm9Am+oEww
	 MhdDqKuSqFx+azwHqA67vKcSV1pp8Env4iD7EJ8VOu/40hBJhf4LK5Pir10Wt5b9KVNRZ
	 +iCA/e10X9ojTtioJirMfCkdXC37AoLDCaSA/wDZFEgOkXgj2/NERKJf9BctfVkYPKG8N
	 UawGit0YH/PawwsfC1t4i3rIPZfCJTBIwpvHPQIjJe5Qgdyg67lPxayhNtppHNqYO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616261;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=tYsF891075nEOCqnFqg84Df62sAKnE458EJId8mcfJISrcf84ERy4XNfatzpCDTWhJ74
	 3LamvSuGwLLezfjBtbx9EK0S1qTAXAi2xJ94ojZAszKC5n0U+pHA2xdOi5YdQEmipv0lw
	 zAF31am72tqiRUiN5JbMaiWnweHe2gY7sQ9LAsWhSjdF762+3wz4xVF+dX5tGjw7CUun7
	 iRwyEzlJvVeu2XXHE9wg58gkenE1qSdOwKvie0J0NBCbOcoEmySZsRmy0aiEWaSPzgIKF
	 X6ZC2sUD7gYwYzvXuCeEQx2VbZFkDqe5YE01kR7yBDfsGipLSGLd7aWoaCrTKk6cgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QJiBdxOW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UymFlXSi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6CC606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QJiBdxOW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UymFlXSi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616260;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=QJiBdxOW05isRhE9BCy/fSavv7jioNzrTtsEVCRMlLw6O+INqq5sorCOx6mROJ8Oq6rs6g
	FOWD1nN+WXHr1wuYUBgkQqOguweJ+GUiJAMlIE811DAEkJM+mu7q4H7g4xKl2ckpdhaIgU
	WhYdIW6GDc5FnK7VVIW8Lm90ql8a/xc=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-553-TxVWzs3sOD2-LhST0HhynA-1; Fri, 18 Dec 2026 17:50:58 +0000
X-MC-Unique: TxVWzs3sOD2-LhST0HhynA-1
X-Mimecast-MFC-AGG-ID: TxVWzs3sOD2-LhST0HhynA_1797616257
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c56be381570so122974666b.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616257; x=1798221057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=UymFlXSi16w1VEz3EVpOnYPAPECSOFx50o74dIn1qsWBOm8f1XUia/4DlwRR2r8eF6
         xh5c93vn/a4om2x+goaM1ITDWpYKt/eg1+WGfyaHBZqLTSA6Fh3Xneb0CsGyZMVDue/S
         UTGxiaB7VIvzZOueo5xdRFP7BOrnMp+F/HbOJ2o92eQ4CsaA2d41Egnk7KZ/VJ0/AZfp
         3DrIDqXvgKA1NK7w1u+v1ZRRM1kTrVrpaj8SJAQ1YTT7Pye+4TCVWKeOH261lnbx/n0x
         N7cZifjh22KrtFzerz75kpMvHq00SInXsjXnGF4EK4zw16uqGXNsr5FeRarfMXUd+eAO
         GySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616257; x=1798221057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=gBeORKOHkqc0sR76LmAs/8DB7I3Jd5bYJm/lyMxiUrxqNZDu6TSrNax4Cm6Ist6OnH
         m1Yk+6+rnenWip9AiuMCjf4vEvSl+VFIKrXOCxyoDOE1hcN8D6tm8f9ZyoHmxM6h9puS
         k6CUHqtdmFQCzvKW+SZDKyCZ3EP6bjw+NAcFDwgphFpdBrnvY+7Yg51WXYMmc4x9uGkp
         /zUXuJBV7Tk136FWZnuiZAdpfNIDoAify1ksZS89nw1XYEV0nXzWVzAQN5+42H/CxmJY
         rEeeYo6dvikmmzZO7qazlxykBl4DxDhCqyInYTWzGGDbxU829WGVx7UmXp6MI6mJoDPd
         yqig==
X-Forwarded-Encrypted: i=1; AL+hErHgqIlqghxM1Y+x0H0kBYK7cvrpBgiBHZMqUu8eghZisppPyxcqqXJ9gwphXori1p+Xf1xoLF8L5G3q@vger.kernel.org
X-Gm-Message-State: AB4q+uG1aaNHadrjGG0vikULEHg4L83KfxFJ0NXl/i5MtVpUQ2SiAdZR
	z2EWNF3OwDnNWfjkTyUkOEYFwp6Hxh5oHP/5CNOMEmc/NbKItpqOiKZJAIxAnkoJ5h/L+vpy47f
	/lS94idNPBMEGPozW+SiTVuW7fIi9IGKT+HuLQItFDoH7o3CoxV0n1iXPVZp2a6o=
X-Gm-Gg: AZFdTZfFl7Bh3CFIF/QP8f7MzEZANcKIvRIwTdJ28G5CTz80L95Rs5oYGxfNKKrmEeg
	DNZpqxjpWphKXG6s9XrE+HHuxyG3Cim0LyWxY1r7xiQu1wA9X+EMI+1QOJdlS7Lox6IpCyF9t6T
	85PO0mH6ydN3noiIV9WkTxCV0ZxVBneLgSkin268Y30LkSaMjx9ZroCF60DG1wSLvlv0s1NJ/HM
	m4v0IKAAoxySPIgWC+aSYB4jN/Xew1RM8tLKz2sjbKnWYdya2/Dig23Nwu5Q1Y0sA/c2MCvtkDT
	mPEHmV8/0I39ea53+E29hJqlIZU4smKh2caClLYcjo+snNexC1S2w1cfalLVsLJ9QnChyRgL3lO
	OZxMgbJ5P1o0Ar1QuT7E6JotDM5hCJEsrrO2plY9RN3td6KVgMhQKwv9AUWhTtOrakbWlYNY9Bu
	hPKIeC8rXsrD6TsWjvgN5fRpzPzJPFoF0RvpBoVBI85tX1AriRemw//4hoyXlSt3B1+1NFU/V8Y
	uzQNa++lPg3vG4BADyAPkLzPdYrhosA5jORmthNGC1z+Cth7eYff2LfcJZZIgc=
X-Received: by 2002:a17:906:794d:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c56a326fffdmr502741466b.4.1797616256833;
        Fri, 18 Dec 2026 09:50:56 -0800 (PST)
X-Received: by 2002:a17:906:794d:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c56a326fffdmr502739866b.4.1797616256512;
        Fri, 18 Dec 2026 09:50:56 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm282726766b.9.2026.12.18.09.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:50:55 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Burton <jamesburton@meta.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v2 1/1] libceph: validate AES padding and challenge length
Date: Fri, 18 Dec 2026 17:50:54 +0000
Message-Id: <20261218175054.4046908-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214164201.3047766-1-jamesburton@meta.com>
References: <20261214163724.27862305a7f0.0@meta.com> <20261214164201.3047766-1-jamesburton@meta.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
