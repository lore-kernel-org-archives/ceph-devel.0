Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338499;
	b=V/hesTKZwQ8ppY7sBMG6fUMsO2lJRSoKoP/613O5YqBBmHbVPyYpjzsTxVD3m57NnBhJ
	 3LQ/BHlS6NgHSMZQ5hI3Ohxt/l4NF405djghcaVSosmELhBIjzhE4z1Qf/33UGaEnjeCk
	 FfFWZw/rJJTNTezWdvRvlXQ6VebouSK4fDG3ZOj8pzBSySBbD2PSnZK9RDmyHRoxHGcMP
	 WuZrseqB+fnm/GMcBusg8wSS5pQqww1tSX76afCiPm/QaO3IGUKBPvC47xyBFu5wBC8+P
	 ppSowcuPYjuzP19/+9RlE2PpQtT9QJ2ZqgTs1DqR+UMt8CcJ0EVM+R7IEosZqUsto2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
	b=j7o9E926UXoM8wgn3rCNulJ692wvsC33cjOo3Kc+RA1ymGMO/hKP9s/vcNE2hk6ZWQLp
	 JnKXZUcQMEHfJFZqyy8Ht7M5kBO74Y+vasHeHz8aDOCvV5ztPg5lXuCoJVSeMezXNZYWM
	 Mc7lNlcuCz8x3MukfB7tdFOrErSjcMuOlTT08/JVVAlNrwsVuqaKAJGpSOdNg2cPpdp1d
	 PGLfoClKs5FFngPYktO0m5rSAj4crn5hYPjsHqITujeMkfhhkm0RfeypVqebXYcf+2qhk
	 qBYvylYl+1c6vWiXJ4UdbTZ6DvmRjwmP3p/JVSVAB+8HP4UYvYqplQTZC54Fz0SndsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F2R/WwQV";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C981606A31A
	for <ceph-devel@vger.kernel.org>; Sun, 27 Dec 2026 02:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C981606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2R/WwQV
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so6519402eec.1
        for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 18:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338498; x=1798943298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=F2R/WwQVq4KiWifqUtP9qMfhJZfk9193kT5Zz+kj/XZCGsJebX0Bv/Ud+h6eqXZaNk
         LuD2cPYfielRiffP3qeMfX2aMhJ54djPIoNPf/ehAwCbTrGt03+9IzfzEXsnov2zuWpv
         wyHBiTlK4PEEbI+BpwTkPbs6QrQnXIUoKX6R5tP9SgPBRbGOKcrpzTSBvOZcWAg0m/7a
         sxTCxt0AEjAja4kACSG0yrGV5yaLdYYBZrOd9Eo1yPwH3vyR8a1DXq7ksghdi1FVa9HF
         QHclxgRpWrDgZ7mTx/axmBmYvb9nMpDxnbwpXPN2ttfC7L3MYd4C2/MttJJgzUrU7h6s
         9GAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338498; x=1798943298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=BlhGFgxAmfysRWYLb7S54bBwfeNPofzhOo9AK6iq4IOdVgn1L/DkoCKFTkCyRHYesx
         n+hPqWn4U3+HJXl3/J8yYS6CsoniV3mZOULeQkdd18RUDRbKLb3Oq5+CNj7NJ/SPDGGB
         xeqWo4StB2UTTHQ8fHyCTl9dsX6oPin+j3r0j25Q6ql3JRSN43jHa9oo1yWdr8NgfGEn
         ZdYn1r0ys0eQwUPLNYT7GNS0Tkfmh1fLmGrkRG2Uqr/HyTjrf28fd+aAmGxGtqk6IbRr
         vHqp9I2Vm7UhjS41pcjQFTeCKLDAVi/fLn5ugHqz205sIytkkqYjI32dt1FmrqFUeg3S
         nL/A==
X-Forwarded-Encrypted: i=1; AL+hErGanIE7zzPQ06j29jRIfXaMAzO+9Ci9D2C0BzUA0ouGWv7p8iX6dX0Iub2IY3m7m/N/f24XNAAM5xvt@vger.kernel.org
X-Gm-Message-State: AB4q+uFJRzpiCYHF2aWOBJm+x9xuxUGzI0/qpM4zveLfhZS6w9Fwd33x
	b67CKezRfgJ+hFaIYF2eBZuc6PU0gvpKYrG4alZZqzY2vo/CcCUQC/Uc
X-Gm-Gg: AZFdTZc6Y3enJMH4PPxmkQxLQNYjx3IowToiVcdJrVSk2PD3g5XAg9lLtM9d0A4CbSq
	HasDW94BZKX5Bt1zl00J09KPrf5kbwvi24QK6ynVHrgxhMMiTw7DI1JlbXi7neNsQBcd3CPi9/w
	zSS1bWAPM2IiSNWRHLlOu8E2nvRnJmlnGyiuUSZmv1IuAKYZtJo95bx/Mx5y7mo2FAbK0KigzFm
	PUHB138Io3+qImoIDh9WjC8mObwL7mgH3mBh1AleVR5tH3dxJTSybQDU7SL01WjCSY0cf/gy3qS
	2ZXsf9g9EZb3yg60fj7oGucKybKhFZRe9voGdoUvCaN6bFAVexJ2zHiyk+Z5mqJTx85sD0dAYlC
	5bV5VhT64kRxyOMuVzPTz1GDUnxjxNoOPNff4pd/XBMcny6li0GZMeX+lzQ4f/UznLIyqRp/EOn
	5y9w3Spwc+Lb+QDU7tJwsUVshsq09FTamj9RHhajG+s4Bd+fPSofO1y48/Mr6tWSIQV+Xuddp9B
	SejGNqpm4lEVcc9L9JfoswBGLSr6CIxXY/yYZRQNNxZSARJD3kUxDbj47YnGrM2o9Ck3XyxRPJg
	YJLods9bo1D6KG3TFlcuYDMZpCR6IiaCjAOcDSs0ygx386qeCfRf54MQgZeFF9RpLh2CqjjWfFg
	QSHi4jJ8E89l2eKniIZ1Eey355qT1vloibM0NaHIljos14mtLd3YqePpS7l1AvH241WLJ9QAkD2
	Ym/IWh0ZcqBEfVCiOA
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr24214735eec.7.1798338498088;
        Sat, 26 Dec 2026 18:28:18 -0800 (PST)
Received: from localhost ([106.222.205.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm53413396eec.15.2026.12.26.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:28:17 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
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
Date: Sun, 27 Dec 2026 07:58:11 +0530
Message-ID: <20261227013245.4e924092c6-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
References: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

> No need. I just updated it.

Thanks for doing that, and for all the testing on this one.

Aditya
