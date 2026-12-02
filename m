Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187151;
	b=07JN9CrtuqvEdS8Ubfur08har8nKge8Mz4zuK1rcMa5onj4yCDUl+5jK2TYhOLsJHf+c
	 QdIiO8UjhgbCT2bE2iipRvPEUR3Fg6c9a+AmewfcQGBU9x0B2HUcnEd6KhWZWFicFIQFx
	 hNpxO2DjWRS+K7C0rSStObkNduX6VsWzkgvhyat5Hx41oF73Ua4px5zHrqmolmI93F68l
	 yuJE4e5v1mB80Ml3douKMXrphlKBq72/Sl/NlHjTIm2yKbh2aHmQWOCE9V4eP7qyifNQu
	 BXbcHpIitGydPYKnl899VwC+eGJYrf/AReYlnL7WswMldqpq53nMBeD873Bt3DVMEeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
	b=sLx5h9MLq+NUu4KiPrzrzBIV2h0tolRVP+8sMVaicH/vpy/Xztd5DAFe+Q1NxI9eea+V
	 L2RyzTluakAOwWxAh7xMXzRFvg4wYkK+2CJNQuN/pSvdc/2473uTW/Vo0LexQQ/dFQX/v
	 pNkxNXMIlgpJj604OFOPy2AHZ/kcUJ/aIMTaPphsKGExUmv+82u6gDxYnxUo61IMbMRAl
	 RWFzir06SREqP82IA6Xk/AYHTLxANyS75Zn+GgLje4aUD8ZN68h3m6OQoW3girTs/sQ/2
	 wEcHDPQssXQZFe9T7lkNY5Vl2YHEnQQwxYaaUdkrnkU5Kl4AIbAUOt0x0U8Eg8tSWxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B88606A31A
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 04:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO
Received: from pps.filterd (m0355792.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NYq6F2269235
	for <ceph-devel@vger.kernel.org>; Tue, 1 Dec 2026 23:52:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=P
	IHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=; b=UqTUSkcp+3GYb2woX
	pam9eW6BYJivFYi/ei5b1sEYAGOyX3isEfpPGq9BX+oagvFnzshYqucc43HdQEV2
	OlKa9HFrrCJb1en5SiXiJZVIwqz4QUyo6lofV1jQCHwfoGtQ9PQeJabbGq0xwiD2
	E68w1qUKplW1/uNpyMQTldYPNlBfePhOnYSoGEJuu4nTD9kD19t5aBRUXuLng7jE
	xHUfnqU/CFPoC8IUHKs5WeI0fEp4v74RnHvfn1zvkOJASKYj7WkVjbmT53H5u0XT
	aFpFfEutVqxkXXhI6fv2ZB8rG4v3NGqBhnIHUsSIwwbpIv8vaNixW+2up532k716
	hRV0g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81puh42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 23:52:29 -0500 (EST)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386ad819860so9401631eec.0
        for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 20:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796187148; cv=none;
        d=google.com; s=arc-20260327;
        b=Ozrwkw1YoLsVcy+TV3fLuY7MHrzwdW2NzxxTjZ3HlgW+1hP9zrZf4mvhVMesGj+RK0
         CPtH1iJ0HNbmslXaW3AI1PN9k1NTRj+pP0FgbK0iRBHiGczrHpz6nK4Q/XH1x9myHwZ+
         0bP0hjVPf8k2QnVbPdtHy5wCSpyeb5SpblBkvn96Y9K1nCjkP/XIDe03zCDHzkgoR1ae
         TVVojkndr2BB2lg12ItxZGhy2UwrvwEWb11/9MSUrX4GgG2Ax8l31sebV5ZfNwGu/nNe
         Gwn7Rlh2vqO9kTtq5w1phSUtL8goDv9G9iHJ/BhaCcsSjM23iAalji8zy81IQJ7bcnN4
         9LNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        fh=pKxXxtau5GgqkzfZIHIbEToc9FW3YEljJjFr+i19nQ0=;
        b=EXOHr9QO7Nl1WvlT+PNwdN5YdEsqR2gJwPdcH974TBSBL9m8nYXW7rlKgDho3D52gx
         prYrHcqsx4m73H3Bi8l0Em5T69mAO4oZvBjd2fI29RtG5dH5gzLvbN/G0BDYD4Uhe69m
         pUPRALW3FqwgtRJzLQQeODDDqS5Tjy0rPAjL7hBJ/tsYSYGD1BpPO2oTO8AJepWORoQw
         9Nq/Em2ai0ck5KkiFdvxypK3P+oR7R6ZvWINX+gFKALDpsQwQwgdLB0LJ/dAX3nEbpau
         MsfZqfKPFXh5bdwRyYrGf9vRO7AK8TZ51mWFSgWz+sgF/nTA7dqxCVbZRXc7MdQKwuBr
         KxYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187148; x=1796791948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=L0iYQXTOEVDSgI6EmQUG6ghU22jC60VspQxYRQnGh2GeMf2Je1EI5fv7Ys1ZKaefGv
         bEI6EKOA8b0Jz0AY3jvPXCwxy8KjO53nlmLEWaJU75syVXF/cf31BJ8bD1b+8ytdUi2A
         mwlhXQz/G5N+YkVN9EenMhONGZAEvTRnxudObc+/IkrzST4GaHFDhosEJ4vWgSzEPMW6
         efwiu35qVfghyYEMNFOqcNjsGrQRkBnAkyDllhDcHKnNmR4Gn2YIFz5VYgqzZlJsi9/+
         krb/0vGsRJDYpDylxV0sH3rDNyu8IYR5UAuU/UIf2oGdLMisDvY8Dmzye0bhJDBi097j
         jcfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187148; x=1796791948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=YQdGZqHcEu9WhHN4BR2t2Mht9nM05sYhxdp19JbcbKwhgbbUD+G8MQunsr8EjxVPrO
         4fgfBRB9K2vyOYwROhTOIuz7wnBoFnN5qIZ3pJfAYckqZ4tGnEPy7rNVC4ZQaa3b8M2r
         FQbcXtS677pPLXxAoBFcfT8Fa05jyq9NHc4h88ypDJqBf96JbQnbc3XYfEtdvfPH8GVA
         g/oPeXJLaCSxhvJlApgmoezwFhstTK8H1tEi9xmx0iY06RluTRfehBOa1ZkYhfH7Edob
         QKXDy9UWqM/Ua33tsjxPLJNEJHK53J/yVELJ/kpHCsWWUOpFjWIavvKBWVw+bH+JMrMo
         ndUA==
X-Forwarded-Encrypted: i=1; AL+hErHxDdnogVAy2t0Blg209XXjUojCapDANmoQSIMZUn709rzsWJDsvzl7sXkH4D7Z7qTkhKi22G42LM90@vger.kernel.org
X-Gm-Message-State: APuU4Z+bcHYodhMPyZ9Ho6DOJpUUSbTJ8Z2o639vcI8IZtEMe7bGYn5I
	+zuJq3HwkgH1uVKuy4NNxJ22yemXloBfmey87ib3DHNnGlal5CdSFS7BnF+s70poxSgbCXyyArC
	gbLHYYp7i8TgHNHb03pyZNGohqfjwDBV3PKqbOg/2ro58QWpmdFMy5mXtHJCgb0yKDkyEE1I9LT
	lAt5AGrR5Yo1jiiD9E3ypB6jKdvL9KCFGfK9k=
X-Gm-Gg: AZFdTZdqLSRtBP620GcFs90u87jgTu+5DKZ/wxv5bK4qA+yS5bQpybBm6Tl0vdZ/h3t
	5JWqbAHCd+n7fhMrdSeItV0kGoP3KWyFLWcxQZGqVGP6NVgMFaQ0sxMOOkTzR8Ufx+K7Uhzqa6+
	FwldT1UJx3CfLS1rjMIrOUdOTw9yEp2PbhSNX7VXQfZCKILZWo31QBjAuYTA==
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr30684555eec.16.1796187148513;
        Tue, 01 Dec 2026 20:52:28 -0800 (PST)
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id
 5a478bee46e88-386b5660d73mr30684524eec.16.1796187147948; Tue, 01 Dec 2026
 20:52:27 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032756.265377-2-kj2864@nyu.edu> <20261130154441.33052-1-amarkuze@redhat.com>
In-Reply-To: <20261130154441.33052-1-amarkuze@redhat.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Tue, 1 Dec 2026 23:52:15 -0500
X-Gm-Features: Aa3M54o8y67RHkGOg2Qn30W37kXRpipsoRhDTS0l2SDvk24Ro6dsSr2NIjOp_os
Message-ID: <CAPqbLS1tkmzA9=KvSw20iCqLJxa3+P-E0n1e2f_S94J5tDusYA@mail.gmail.com>
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX7EYLaGEKQ78E
 oVdR2Ds1xmKfZ4qDb8wUE+hR0twgmZp1NvVDjeMHPfrdnHKvJnliV0498Of0Uuh25j1G5gdyBdT
 T1FTrJpBwspCWw3bYK9rhjweyPXd8F8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX+LRVDMmIQ25g
 ijS8qW9JcpMWOmHopjJbVmzW3Y+FtpqUlMHuYBmTctLE0VJ0+jMdi1tri/jSkY70Wdl04JAJ8lC
 n+17KavB5AjsBy/78LkQ1Q2t6c5K+ntgOCCqjj42RZY2Uf9KRbTcVH6bI/KU8jkv86WumlralaR
 lMRWGAwzgSjm4dEEBMOeKQkAOiIpDm2vckCbLTQbmAO7Fu4zJH5Ty0Pg8p6ba7lXnhTmWJ1tWi1
 p8ANnk9YSTwNu1N0uNtlrpEtMoesjoFGLYJlNo8uGmkMmPjHu1CVoVY+Stg58tFvw78ZnonDKHH
 Jj+bYbqwO7jmRg9blEraANB6ic5pjm+vJzDUEYKGHjU+MzmecOzCDzVvn1FNT3RxjEoSBHsr91k
 1lYIVGCGwcMFCVBbDz2ECuKCzKNXCsG+yxI3Uqhjg/HvmbFOm6zWcfLwgaLX06VqiClL81NVHEK
 Mm+npkCVC5j/el6AmAg==
X-Proofpoint-GUID: ZdE1jp2Va2wbg1UT8wgn4-SIDSxRPlWf
X-Authority-Analysis: v=2.4 cv=cNh1IVeN c=1 sm=1 tr=0 ts=6b0fa40d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=16cGfGHOS5B3VL_TWyp6:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=QzIzIrvco3pBxalm6uMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: ZdE1jp2Va2wbg1UT8wgn4-SIDSxRPlWf
X-Orig-IP: 74.125.82.198
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0
 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

Hi Xiubo and Alex,

I've read through both of your suggestions and split my patch into
two. Please let me know what you think and if I am missing anything. I
also would like to ask if Xiubo can provide more detail on the ways
you test my patch, for example code you ran or commands you've used so
I could do more thorough tests so I can create more robust patches. I
appreciate the time and effort Alex and Xiubo have made to help me
improve my patches.

v5 has been proposed:
https://lore.kernel.org/all/20261202045041.130195-1-kj2864@nyu.edu/
https://lore.kernel.org/all/20261202045041.130195-2-kj2864@nyu.edu/



On Mon, Nov 30, 2026 at 10:44=E2=80=AFAM Alex Markuze <amarkuze@redhat.com>=
 wrote:
>
> Hi Kaho,
>
> Please send the unsigned split counts and array bounds checks as a
> standalone fix for stable. Check both the SPLIT and non-SPLIT paths
> without changing the existing snapshot error handling.
>
> Please keep the fencing changes separate. As Xiubo noted, when snap trace
> decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
> still closes sessions from the messenger worker. The new fence worker
> also runs unmount cleanup that can free snapid mappings still held by
> live snapshot inodes.
>
> Thanks,
> Alex
>
