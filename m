Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559226;
	b=vtAbz/6Hl7/M2XKXrIZSp6VbYZBRinr7o94CqjLq7m2qCIg99wszTHT/TNBWdy7KKzj1
	 ESXfmuuYlWAgvb77PH6aIU43WzdDBV/k3dr5uy1bktp9WM2ICALPJyBwUvB4WHwN8ilm6
	 MzP3wJ30MPnFha4RLUkzE6kMMHM4vYqznjpZjJRjPnTOF6MEbBCnasQgFxvcVC2uRD7j2
	 /LOH5qyTWiZXCkruy1rs072Qt6TaSdbh1/FpdLPYTODYvP6OIY7x1LEaMYio/t5lq2hkM
	 1vCVIFrNrbVLQuhHgx7XXFER26Ze9Df3I9UJN3j7D0b9Se7WYaerqMLYVOjLWVwWK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
	b=FIC22zo7nmr5S1B3qnj6GUCEeW6cNNIzLd34aBie69SGuONMnboREf7lCSjTdoVhuUic
	 b/Xshl/U7B+YBKR9s7wiJmJoB7IvyPzjC/F90SVwdj76NWG181y/YYjNU3iLIJS1qQcxr
	 O4zDG1GVUUZiQtryYJ4Hv0vDf8B1rh6sxQ/jX9Py1tM6b0ZBNqXumd0WanfksEWP4yhGu
	 RIEdxcsZYa1aiElvc0GJF9xT1fqCpKjKi6WH1tguR1ZQYTL113MKLdueHMaY7xs8emOY9
	 FVfAbZFbMQTZoQAv8x+D8Vb5YwHYBDHW6HDAYx13Kr7g+EGPzDxARvNRWybQQOc1nzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD83606A686
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD83606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd999df950so10786825e9.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559224; x=1798164024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=IoZ0+3FnSMs21Keagv5phJ3d+BbLjPDDvbkbSxqg5dRbupXQEn5cLpYphsBRmdF6kF
         VhdDlwWcnrG9tubYctixcH/2O8FQE+0CJheX4FkOyOIM2aJSvLttllh/2TbgGJ62Rxxh
         66r6L5P9lBckIX9pnG3BhUuXp6UMMHPWkOXelqxPp9sS9oJjosFdqtQFm/XFw+94gSMv
         jNZUV7E1ELcvlzFlFFAExZJG1lUcNf11MGFgSdBNQQrR68UInHufTkcQ8xgOBKHRDfz0
         9LeWIDmJMK8uHKM1Y1MVww6/WMC+FYfT6HuCN00kZWKF+hw2UWOZcRcJEglWtfBCos1W
         QetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559224; x=1798164024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=zamemjY7gb7j4kjjw/JCkoODY2Ab6VlxYIOibo5htJNsDbC2L4CrCM/NOfDx0VvAFO
         4A997ncMV3AcHoYdPdzd8A/1hZ7jT9o43UHg+Snu7QjDwf30YoxD0L/Dbt5ihAtpaIDI
         B4nV4T8pELjMX1Fo6jx/y466Ru0YQ6DMFsfxmdg8sNXRVPN00rHreiHya0G4k6S4SvYU
         +12J/nB1mcy7ZtTePLheArswIrqX6AC77ZI2g4Iq5M8AWNOQT19r8KgFaNlBdYru0BJ+
         K7A30ZnNuHbcQw6nAwwNhFK2nZXgeC46MuQeIwE8xwianzLF3uWBGQfB4u+Co28DXqRL
         xPtQ==
X-Forwarded-Encrypted: i=1; AL+hErFAZzyahYKep0H4MDKz3cmTbXqQl1fRv/0XajXUWgopc5BJ8DWFFKQfeWJF2KNVVBPyYptjKs54Tisg@vger.kernel.org
X-Gm-Message-State: AB4q+uGKNT17bY6FEJCN0hVMeFo7DHh4JTy9w2Wc0jRBtQYPbHexxHMD
	yM6CdBi+sfUcrQBl+GRwZOwur1tcinrp/px5MN0gpXnpLC2zIPKDSeXMc5vxFQT5+i0=
X-Gm-Gg: AZFdTZcJfhnalkWX3TFNbbbwdxK6Ulc5NOLkdP+Gd2MP6ghh3Q85QayBafPYiTO81Kq
	+65ZjORPVaQtaaenstr2TU+s0rz2u2rBmLIkEROGoNvsXnq9ZUDYGWFbHdmTZNZzUCWNaF3IRij
	w81RUWONfgJ6HSrIOaSZZT7LZkohIlIEMjhmAXS+FsPBZYwvvpDOQVPnti0zKGLRnQyxekL+Eb/
	oCT7+EynnVhFZlsFqlruBI4SIEcs+/OIJDGNu9G1Kz/E8FIKQZiYPJp5NW1a/jLDebsb7GkgD7V
	itBMK9iZnfx/4JLwmWue4GqdvEYFPbI5F7WIxrqmJOwvBSwDrNzQPjaVDAunsCeDDeaN6Emvl9g
	IPeJ4P1eTsDfI+Ikc+mQnFuirMYNN7O7cQLESX9D+DPF1IQzzz4daw5ZWpa4starVogUnqXanBm
	1U9YfcYLM8TsKbwbnU+xgxRAASjUg4ywSESOWVlcKjrbQSydrvqqj6RcX2TVyvKfzfI47aDCpBw
	jiH16Xoax66yxAhFUdrjMGsQgXyRd9IJ3etjrn2pMDUmMEPTVip2cn4o0nXhqaw8sWL1G7v69Q5
	bHN1f24KX85bV/++gMN/TJJda2Qk0tzjJTS0P0+0POExFXvgjyvkMqgmEwr5lxd+0f6vjHDLqUJ
	Ir9zkxIOKShJlb/XZzMqXa0bKDKsMXrccxy/q7IzKav3yiJ4hMrIT4ncHCKyU5hTn+azJ7Wp/AE
	nN9CBDe6Y=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr49079935e9.19.1797559223761;
        Thu, 17 Dec 2026 18:00:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm1078867a91.1.2026.12.17.18.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:21 -0800 (PST)
Message-ID: <87756e6d-a6fd-4eff-aa97-758ee40e19d2@clyso.com>
Date: Fri, 18 Dec 2026 03:00:16 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/25] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:40:55PM +0000, Alex Ainscow wrote:
 > -	if (osdc->osdmap->epoch == pi->last_force_request_resend) {
 > -		if (t->last_force_resend < pi->last_force_request_resend) {
 > -			t->last_force_resend = pi->last_force_request_resend;
 > -			force_resend = true;
 > -		} else if (t->last_force_resend == 0) {
 > -			force_resend = true;
 > -		}
 > -	}
 > +	if (pool_forces_resend(osdc, t, pi))
 > +		force_resend = true;

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 2e63876d2878 ("libceph: check the target tier's force resend
epoch"), which already moved this block into target_force_resend()
and calls it for the tier as well.  The conflict is mechanical; to
test the series I took your pool_forces_resend() and
calc_migration_target() and switched the remaining
target_force_resend() calls to pool_forces_resend().  Please rebase
this patch onto testing for the next version.

With that, pool migration of a replicated rbd pool to an EC 2+1 pool
with ec_optimizations, with a krbd image mapped and a writer and a
reader running through the migration, worked: no bad data, 24
migration redirects, each resent, and the image matches the expected
content afterwards.

Thanks,
Xiubo
