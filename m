Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679140;
	b=b4xK6yLcW5GiNy1NrA45dLMDzM3AF6AWlpZCCyv4ec131xHyIU6LEioQ51nV7IlRkZrd
	 SvqvhkGsuuVEzCxMnDIti3Btt399KMvRt3Cs/gMywnYnHKv/NObwyo/CE2ZvMQs37qhUU
	 sOePzU/nW8MlawViBocQuF2H/veLeJCSfh7Cfh6QhXgvXxZuyemFbp861/fmO5tFcZlMa
	 SqMFi0P7Ci+5KkS1UmMDP9Uv+7+ZOsAkuKXWgCsA0LfzN1xNG0uuDJAoaMm161F3mVHNv
	 mfPwGbg/C/CJkVVGz0GxDj06O7lKVS8T9VSMu6IJcEzuJNcbeLYbTtBehSyZZzyGYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UQxca2XJU9zDCx2UdhMgSizYfgh6lehSa0f7oAWEf0I=;
	b=uLheyHcQv7UKGqHNbjcV+GHPKzT2DMPWk1k+SEEWRu4Fk8UaTsQ3z2Db6mBZZ//h7atB
	 YNTvthznr06IvnuUXnZSrKoqLPaskw1JhD8BqV5oLiTYj4pNBMa/GjRehaFhtHDmz0NAH
	 LaUSw5QrpoOydXuMSOemPBc6Vnbn33cb7/AoL+a8UBU8E5XHNuDHZcSjsARBZPvlGh8z5
	 igRo68Puz+5FWtymj03PKBWbfO+TMeFlLTVE5jal9nHeq2+t/JX68F9HfhzrqEGmXZDoN
	 XPZnON1CSId3f5Hb6OOck9QcWWhSL6euKgbGwwBWHH9lQd4L/clTxljIyXXE3rgsn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TGIeYmKn;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A3A606A31F
	for <ceph-devel@vger.kernel.org>; Thu, 31 Dec 2026 01:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TGIeYmKn
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5a9c790146so52322266b.2
        for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 17:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798679138; x=1799283938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQxca2XJU9zDCx2UdhMgSizYfgh6lehSa0f7oAWEf0I=;
        b=TGIeYmKnodmGmjB7Qn1iqSUPgZmyvVh+zYZ8ZMU1xCsrVWt7drWCbD+HclA2S7bO7i
         NkF1Hb0y1JfMZAE9qgu5WxJJoQCmPwXvnKBqUuR+NZHDVomXwezHhQuhAcJWoVy2epi7
         6FsZFirp2Lmc2l4Mt6icYNdQ6xwzOPoTXVjgpu/wv+oOMyKqqMmF1d3xulxekcRhSe/7
         fMLO4a7o9xqIXXFqX50AXu2tBYIiDkqiAPOBkUiPEbpCUy2n9/DTLV4uMi/9PtxbKOjx
         jN13463cAG4B4d9yWRrQ8Nuez8FkzHYLUObl4ZnFInRoqh/FvZtkedxtOYJ7WlX/7qKO
         78Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679138; x=1799283938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQxca2XJU9zDCx2UdhMgSizYfgh6lehSa0f7oAWEf0I=;
        b=GS/IQ3nhsEyeGJuJydDalaU1mpwRSTZU+yLmJg0sRtwNS8QtJlixkmbx0BPToIu9Ej
         KCQcSqA7M+zx3jA6D8u2d4prg9pKhSnl8Iie5gYHSu/aXi0ZwFgNzn61kMiC/EwkWAgu
         Zy4UkdM2fYjdFvQpZxQKXlY5BUbC/WYbgcX2SBNcIC03BBQzDyCmj4x3JtU6eI7U9V5P
         UDz6zjpmNZc/XHvoaePxTHsaSU14GsK1ebNg+ybpUpeJ28cOfoRCJnr7DGMNiwT80s8Z
         8rP6ue18QaNFGTxj1PI6T2nqVBYddEcl1TFFYokj3/EHp8vFddZ67/X7xf6+6Zntredx
         qT0Q==
X-Forwarded-Encrypted: i=1; AL+hErEFMZ4sQmNUiB3mu+2795McWHrHB/FAwpBUFhlfUMO9EaVvNKmojWCfUpNYA1UtT2xbfFPcTcjSMv0r@vger.kernel.org
X-Gm-Message-State: AB4q+uHvyCGvDQnpDYTwbifPi7fBwgIc6tQxLt1+cBT31T3vwSpsK7Dl
	ndUWE899SNfA7bZ6oCZZOZTl2K9+ZNd+1WBjg5R/77WZbkgIoptYQ93mNPsn/w96kXw=
X-Gm-Gg: AZFdTZf4ETYLi5aJuM2lnYbKbPofU1pnuIaaA7lDPm2IgDUzLl+PigwyFHqjp9ceQ/b
	WMwPApfdsAiC00x5nIXpMS9pAucbxewb+umA0EWIttsE6PzuqflkQ7YfRCoqPNpNk21ERV+Ni9M
	85hASTDJItK1veyntjjBE7dabwZAA3TRlFj0ugbUxXja23p12yL7PXCaqIpAQDeNJbmN1sHEkyA
	jSqZSuV3sB0NDtOwfGkk8Vg3tbGhPOjdtY/HdBj7xypM54igl+nJzQLsW8TLvIiwfjc1I769WWO
	7E+vkASAhszwySBK5kNCac3+HBJfOcXNNHrNrNT38/vI7z2s6q2LK8uz6fpG7wRVOlvJd34jwg5
	ZaLTpXN/lC6XjPSad7+v9KOqR34wFmZNH3SMcr5vVR3OAuMzo9mga1RNF7Nuk8/eRymI9ZMZfh5
	C5eGkc9yDnrxV9afDuvv/6J/ZrScNmvBDGsxkgdm9/ky3fgb4/7bENdEW5kb9utD5hy74282oCi
	Tfhux1BTOn/41Y8gHZ82CwH5djRILU1TS0PrHdJ8MoKEbg5TLB4VmWzmDvwYhd5Sp6HPbz1QBj+
	WbtdGWbQvodp7kRTVRbeIbmmcTpX0QrJw4GV/fEkZvULRsDMd07n9p1J47jmIYxZnQe74OojY+t
	pl/rmuN8X7O4zvk+AG1VFkOcdwTuKQmI=
X-Received: by 2002:a17:907:c26:b0:c55:5185:3a40 with SMTP id a640c23a62f3a-c59ea7ef4bemr1520447766b.11.1798679137850;
        Wed, 30 Dec 2026 17:05:37 -0800 (PST)
Received: from [192.168.1.5] ([223.64.40.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm25857489b3a.25.2026.12.30.17.05.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 17:05:36 -0800 (PST)
Message-ID: <337e2b56-8130-41aa-aa5c-85dd42e3d349@clyso.com>
Date: Thu, 31 Dec 2026 02:05:31 +0100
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
Subject: Re: [bug report] ceph: print cluster fsid and client global_id in all
 debug logs
To: Dan Carpenter <dan@pereq.eu>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <azT-VdZfKlScuxwQ@stanley.mountain>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <azT-VdZfKlScuxwQ@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Dan,

 > The d_splice_alias() handles error pointers and the callers check
 > IS_ERR(), but when this debug message is enabled, ceph_vinop()
 > dereferences the error pointer.

Thanks for the report, you are right. Before that commit the message only
printed the pointer itself, so this is a regression from my change.

d_splice_alias() can also fail by itself, and it has then already dropped
the inode reference. So I'll check its return value and return the error
before the debug message, which covers both cases.

I'm testing the fix and will send the patch soon.

Thanks,
Xiubo
