Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773934;
	b=QX5l464zSsO6RACCVp2NA+YIqHpLMVTMRjhiUNpk/1IfLYBi10v4twIVUH2SssfYEHWh
	 dKH0PLXCPir+RSAkDmSHoJUFGcHUVEI74GhNZ41wlfSf7Yrr7kUIjGf4YjxNzxAZnayN2
	 O7i6DR0jJYmYuswtkawOdKP3fqpyTP2E6QWaLLwkk1+R2cUkU+ZJljYCVqwaW0CuC2mdn
	 i4PRGU8XMI16HLrXbUVhV3Y3EK1hHlzjmjxUpRjd0RIPWbUFwv+pHCczZONp8HoFMTKqA
	 qZuWOQLQRNFChjGLzOaI5eLAovx024vV6PPvXl8Vsc+GPvqcESk5oIjhIUz9RcCqB4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
	b=ITmeXplNlYTT3Qv9x5ig5zlkd76o9uXrJOq2aXLLL02FNCDrbdo5yO8pcZyldU3YbAzc
	 /fYOxQkv3Ht6qsNzy33Dr3BPpZhXz1LlVIzGDr8VYDPr9DSUCcXcs961Ka4+MSBpV1sj9
	 4ChIFlmukhvu5XzKqRWtqp7qikcza9vcWUK0S7eevmxh6PAp6OI9dcPweYkFL0h/foqcB
	 xtiu36OGkH+p/4JbXLFz5blYpgpSA14k8RXZTz19eyRwBcgdZ/W93p01iiCGCa4QIOkbx
	 R0z7eCCbTFEVuhqBGhrlrXdvVVk8/wGwU/6h/SEt4rJ1vcowrg4ZBFEt4nzvbU+ES6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EF606A32F
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552751333so40367666b.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 15:52:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773932; cv=none;
        d=google.com; s=arc-20260327;
        b=d1TJd0y+Clj2C9L3zB258JDANia9AiyHN5RAEi6gOyd7UFNiDqV63gA7WvdGYAW4Oc
         wh+hiO4YeVVTeZoy01rS3HGo6bd1KaJPFmc7W8ZToz43DGQu3jIh7crpnZBpbLMHuSKM
         o70TYrJ0MvezxY5kqKC1jg2dJrmzJ1eWmNx6dDMqAjBD6H5K5Trmyjtz4R4ObSzja3KH
         BkQnFJaX1QFH2NOY5Rrg37wWx6TkntATJquW4ZTH8gkz1u1Mw08SfJ9LcvAUR8tIvuv7
         HcfXLqw/3FTONnUCBBlQrmc9oQ4eqo9BY5aKuB9X59SxMBINNiTzIILmAbZEH/UqFfKB
         PQtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        fh=qwTTJPFNZfn6AWPbKjimPGaTE73FAoZJGQkIkHE8o8c=;
        b=kSAhy8+OkjbUInrLRxbHIvnBy5WhsAmll5QzuDWNQXEanDS6SOjpJv5Jws+YdsmMW5
         /n7Qh/AKbVpMi+jigu0JnYGA3So2DHti8UCnQDXWlI8HrLAgPRCk52cusrP5dbGgpq07
         +82jqEmEpidnOL7H+PieoHwA1ej1zHddSPVy3KI/XpArU7OlQi3pjN14B8NqkAPKbfE+
         RsJm8zCF/p4jQoo8/Vk3pnySYuR6ZnJhIXotWkDSjXgbDZIz7LHo5Hr2lf88SRvyPoxh
         WZVTEWGEL8cgP6ElwjM7TTkjC55XQNTg9QwogTcTKG6AB4I12rzanSrXFhVQxvCaRSOo
         d/uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773932; x=1797378732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=fRxm9cvzqkU+s5b5PK7EFvCTuwfoutkWNTWk2xxn2qZO1NwaaHvoEOq3p3MrxwS3Wy
         QXjPaxx8McapGoDf1uYRar+KTtrDoV38Rz5jwxpdhLgrfciS1eYagqHeWd0J5+gYlhNG
         EE2nU8zmwPMgAqO6xSdrFbxvF5DTy5ojVKQ00Cw5Ms+N7H+lCAqdPGhqt8JGPLKe/S63
         Ux3QnOBEvMJFtELl0QGL+caeD4QeFAbfhsmoJ54UdQQbEQBlnBriU47RI5YCITDn+Iju
         N4yFMnqGnxzmRRuKvCvQNOrVGHEKaCNJMCN38TeexEwOFAM5dl5rStowzUm3QrIqIJba
         K/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773932; x=1797378732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=nxnvoVhn0A8ojmRgwu2Obnda6u6Q3XjLzajJ1w1D20kDpHOC6MG5GFu0pDnlpDEs1e
         k/YLfjPpRh9Xihz1UfHllpxa2tQ6XEhwtTLDhHlm8Myf1+Af1gQ0qG/k2kMAKLCZyJ8Q
         +tslbsZuMImI9DMt8VbJgBpQyYAX+tdiW34hXgiuaYzHz+z4Rr95hCuKtVGZLCsD/I33
         pp01Lu9eMkyjPRt48koJu1O6J/iT/Z18vmaF4gN79Z/fXYNOI1BTy8b1tY6UzCSUra3X
         YB417f3kQPXKU4e92KpxkbZqhqAwsAezBJhv0tdbKrDw3yqtHKPlQrYDLGss45fktuol
         r+8A==
X-Forwarded-Encrypted: i=1; AL+hErGvz4230ZdWHMsndtIx8ISTHRECx7+Oa/uzy+rBl2wdiWZM84iCZwI6p9UVUHROQbKNKuZmX/I6UTYd@vger.kernel.org
X-Gm-Message-State: APuU4Z+8L2tsEJ9qOZvTyyUTGq2B8s1lRz4wwti0HdbY5zeJH6MTzizN
	9R3JxaCfwtl01CP89xkKAmKugKoObQbB65v/I76mc4kYMlKgi/S2xg4DRxtY6JaTDRCqop56949
	+GDYnKoLBWmbx/rbDW9ZHMDCL1Gpi1uyny5tUCMVtRw==
X-Gm-Gg: AZFdTZeMqTIxj/5PzYN5a7lzde7JlsG3p1V6YX1K77k7X5ypsskr9sZ+yY/cqktQHWv
	azFnRZhvsp9EDWoFJollGssKpSJnzR4fa2LAd0VH90FHtZ0B4sLZ8uGqR5Jz5qmhNVIAMINMe1R
	zB8/gxvcKdt8lC7JWz/ZpvQsy+EQLpP0q+hVHsVPBl6o7b9sOUqU1vAzTLPIgitslpNy6EpP9W8
	AIAKWrCPbweJbRdCgMT8vXrlnXhhbaWv0fOe2gJbfIb0VonZgDGuWj9EqgeygSaS8OM3MaMcFTb
	3ePrwlB8Q7lZW4yr3tB3xJ0hig/2tt9LrCbAMjnxuDWuaeMIn0zKbIwCfVjVyFN4YZo6tLts2nk
	M6EcuWXYpNQ+MdKht6ZPGiUG97m9WlV06Qv6gS5726VpGah3PGoLvT7Nb2XHUXrOf9Uj6fW1oQq
	P4lqGNfeGyrQ9hvpW8ROr/Vt6kakg=
X-Received: by 2002:a17:906:c34c:b0:c55:8b99:e60b with SMTP id
 a640c23a62f3a-c559666f861mr47224766b.48.1796773932402; Tue, 08 Dec 2026
 15:52:12 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:00 +0100
X-Gm-Features: Aa3M54rjZBHnUXKA7diyeeSA7Pml2BOzNIjEFA0ZaiGv16Rr7wZR0sgQIpgOBDU
Message-ID: <CAOJNxR+ATqaBv_A8uL6LR0KwPfDFPrNHs6=wTnRboQYEkDoFCQ@mail.gmail.com>
Subject: Re: [PATCH 1/8] libceph: free the encrypted tail of a message revoked
 on msgr2 secure
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> In secure mode the tail of a message is read into a page vector of its
> own and decrypted from there; decrypt_tail() frees the vector.  A
> message revoked while its tail is read has the rest skipped instead, and
> the vector stays: the next message with a tail warns that one is still
> set and leaks it.
>
> Free it when a message is revoked.

Reproduced with the kill trigger from the cover letter on ms_mode=secure
(setup in my reply to the cover letter): the base logged the WARNING in
prepare_read_tail_secure() (the in_enc_pages check) 5 times.  With the
series: none in 14727 and 11371 reads, and none in 4932 reads with slow
replies.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
