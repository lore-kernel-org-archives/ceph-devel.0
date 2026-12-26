Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248238;
	b=mZ5ExwuNUfsEz5d8Idrur8GP5ZcOp6OzsAuY6iLvRklct4xj2uzSNIn76l7LPInynhLL
	 eotfwmKMKvmhkiwNgWY0OkyFYZ7XpO8Z8Xm8VnvarVxHI/3r4NBNm1PuUDLcjQLwwUgAx
	 67kEesRCGPOIqoa2pB+OIKYNX0y7HWIwL09Z0nQKyfRPyIqiV5jW0qPROCuDD8tpO5hWJ
	 D+x8/BFCP0GzPGVyVmwn/57b4/OrSgRYwyzhtYPuZkqkujz2vhv294S8E1DwgAZI0Xc1j
	 /e3B29ywTPkHU6F4OshObp1nJZglCUOtWJAnczCLdI6I/zDTXyGw7xFtBuQQeEMYWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
	b=pexY3P5D+yMhxetGKRSm88+LmTol+8Eey4abA2FSHarmlXtba+8Ts+IUjp8UdHZTERsR
	 TnGMO36HSkDH7AEchYZqtKS/UeKkdpMEVxUO9RUHDfqBTDs1E3jPmMZOe4tZ9q6h+xW+u
	 NUr2Lyi0qfWcaMhkMmae5uYgj7BgrY9YN7fzJ/II5uLyKmhAy0RWVHE2q0GTBWNEqBUle
	 3b6NIF5wc7GELIZDhKufatZLyoLlCK6a0kF/+breb9NVVFcpRLCyJP35VnMRsJYQx+vG1
	 U5S2hcqo0TuKmUgokim1wBijUNRKTiOXo4NOf/gMHRHPDH3lVtJCVcwafRyKeEXtOKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373CE606A31A
	for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so25856695e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248235; x=1798853035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=AHliLtDIsgyGq0RDmTyZdgJQ6D4fwLK6gcfM/7LKGHL+jygclhRJ2M6yLvv8l/A88H
         hsPX0dhuh4KOKu8QSDGRXyp72hME7vmMD4DSql6/84gvYTBoeb62Xp3zRdFawzInIxVH
         e5pLzSxs4JkzEmorrt9j7mNQpoMDVxG1SGZm+91IJH9I4Eh5L/wmg0ZCR5NcqJ3ytIyx
         nBBrWorZjdC2PDJ4iZws8nQjJROsEo+sdwtVcNwkXv8aGAsA/2bAdiFUL9QmrOHD6oYb
         ItgAghlRKkbz5Nir5wisXZ1QUMsAUxCl8P1oYnZvampUP/GDP3Jyp3vImRwL/cC8v07l
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248235; x=1798853035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=vS0w1Kpw+xNo9VsTatsGrO9DIP0izzgTfh1Ajrb3rWt/Gr8Dx44HucqkF1eCisMEV1
         0UWPSSnktFHaVfFrILcVfKm+rZ+2E0aDuDYuK7Xk0O9PK1wxcsNppNuL+/ff4UgCWTR/
         xU56ygZb5dwJTyFNo7fnKNS8sXDPMoVjA8m6Fl9F4RLTsAZH6awv+1LsrAQKjChmrMy+
         ATKbVPxCB18c5pLTH1CCWt1I9WsPy4myAXtnWjjvW/LxxB3rJP993V23RUgnjw8VhETr
         txa/Se8WJS+/Jsu0n9V+EDKX5HpDd+VzeMuBDj5awA5RJJfbwKINXsOpo683ejU1aAbQ
         bbEA==
X-Forwarded-Encrypted: i=1; AL+hErEGN9x2xRdVUf12+XwWqLuwfwS2qMd5FC+aN8VMwgshWIybe+dM46vDZNhD4G03oIh28t9oO3RjdT/O@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ5zwK5YmDr+P7OkR5BuLvxrMCyt7nwP7Ch4RhppRm4a6oc9eJ
	+W61rnFg8rvqbGM4Xy9O+p7DUkJSJphx1Bq4MlV8VSULDAFfnPA7gkcT8JY9CGMpzjU=
X-Gm-Gg: AZFdTZeDgLdD1G3pvDUXpWBceVZyyBr96SXNCSaTsaRZl6VWT/N6Pz8zVMptDvvlEnP
	MpZ6dSCn8IUNT2z0BOr85ioYf9wXciDM53sQa99GWigH2FsDT3uenSS+LE2+4nr+UKa9BmfFT5n
	SDW76oV5fWXvxGxqbBu1UF+pKNdElR1I5ZkN14CYBh0m32O9nYgYokK7moOkgy7527/l1TlQntC
	LHrcM/bWwus7tXFXXPDar0+TVwh6oWBH98PfI9Jp+Nx3DqvbkJph4liKB7Ac5syoQOVGOXLQ4HW
	dzaSVLE+lsZ1vivlg9/GGL8pkEI6Z9rhnTBk8hJFWTSQpbXJy2NhjnVWKPFPS9LeR0iXg71zZCO
	vp4qjET1Tx5fjYeIvBrLr3pBdVIC2lEuHnLZkP3p0q4QCXaelb+jS8gPr7k2WY8o8jjqphJcpxx
	eiVnu6RgVanuLMirI/dC0IjwOSp6nbpRbTfdrJentVtiycqaCOfV6X3fqho1sHYbXSBYcWe9711
	BaWO72pq9hSvzXUm6LB8ULoVwJe8pKOoclpqjROIxhNkUBRp076d/UYGdU8uQtyyzreXgN0w73e
	p7MHznY4YZu8aOXHYEcmPbfwBT6vmESEUxEUfcPyJ4QY/26sywqI294dQDOtOtibTEKFxYyjMZx
	jOKkzvjecYbK0Xi/4+0ccsoivNCarznPQZshx3dg21WF5FLkfPj9CWXJkzYbC+KN19SSSU3D31F
	e4YuE2OsbwJhTOj6+OPu26M2IXYA==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr231439795e9.19.1798248235106;
        Fri, 25 Dec 2026 17:23:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm132417575ad.70.2026.12.25.17.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:23:53 -0800 (PST)
Message-ID: <790426ed-e323-457c-b8e2-4704cb74897e@clyso.com>
Date: Sat, 26 Dec 2026 02:23:47 +0100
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
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
 <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 12/25/26 4:01 PM, Markus Elfring wrote:
> …
>> ---
>> Xiubo Li (11):
> …
>>        cachefiles: fix the accounting of parallel copies of read data
>>        fscache: mark an object dirty that is opened for writing during lookup
>>        cachefiles: record on disk that the backing file got a hole
>>        fscache: report that a write to the cache failed for lack of memory
>>        netfs: read from the server if the cache can't be queried
> …
> 
> How do you think about to sort (and group) desired adjustments by subsystem specifications?
> 

The patches are ordered by dependency, not by directory.  For example
06/11 (cachefiles) skips the xattr update for a cookie that is in use
for writing, because that object is marked dirty on disk, and that only
holds in all cases after 05/11 (fscache).  They all go through the same
tree, so I'd like to keep the order.

Thanks,
Xiubo


> Regards,
> Markus

