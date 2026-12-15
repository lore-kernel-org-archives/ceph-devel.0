Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797304702;
	b=xMtWdut/9L6RcbUcV0+EKBVcv7EWJSSTUqQxqDSV72x77q6IWE4HG7TkqNiqAG/4TrXX
	 UsVPKVlDyPIdC/UkvKk1J8Yrw12iFUcsrn9uFC4zWFKREwpQA2GRO3mY+rfL142/J8Whc
	 JI6JaWUGaTe5E3ATtEUgwokXJFc5XraEMbjXbPsIzhNU2tk13+m7ojR7RbBhItWuKam3x
	 OEFI29yy0YUqU8J0E/VYQp3oiNMpHkBSfjrKIDWOv2MdijvW7TpZ/B4uTvh9jqP6JBqXd
	 Qy8I78F16XJin0zjNMuY2nUvPJtx93bdMhKO1kxsTc8NXJ/usST8WNf0KmRzRW/dluw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=ARGHobG5xhUW48uoaoEmiSEYvEXprIhN/XfoKhXoOig=;
	b=pxgy2M2O2vjFdQ2uKUN1ulp3dTu+/GdWgmh64ltDXIuqWVB01fqMhuFEirxk+oaZmVEF
	 KzKL70JsAGP5k7bhcAwW3hzl0zI/eZwLkqMK3b78uquNB1z+ldOPTaWN8byvlNFNvCxfJ
	 6K7dRQwD03n33ew3/F1S4Y8qx33RobV4IJhObz6cHUG2C21swAY0qx1jNgYo4Pq1pPyjQ
	 FwlOYe5KeEZyN5EKYuljaz3LOr9FlJ3HSgY0u+GhGEPnoZT981UDwtuBnO/qDpNIrqc8M
	 HeMkHS2wHX+1JfD6Htl+tkgjEugc+vAziMdYG35d5G9neaDPU3sNmudRI5zggb2BTGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UJOSoTLU;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=iV8Eu7ns;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4605606A31D
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 03:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UJOSoTLU;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=iV8Eu7ns
Received: from pps.filterd (m0355791.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF19Yv63803130
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 22:18:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=A
	RGHobG5xhUW48uoaoEmiSEYvEXprIhN/XfoKhXoOig=; b=UJOSoTLUQPDLel9Z+
	4vsc2uV7JhtbQ4QHJqvNcOiyw7Z+rUMLQ+ZY7xKVA08XbGk4QrxVtAc+a7aAFdU8
	q1qorEO4wBEZi+ljbFfxKS9dh8nrwMqDt6iba+9pNR3jgEiZHUHN3GFk7Uaqjjq6
	lGkqDyiGdDn4uPwiAu5LrYzDr5O8OjKF5jsGeNcKjCHyEIyfoiz2i2Td2r6heL5C
	qru2Is3fag0jKaPNr8NFD6vP2d4k/uoZ/Ap6mi17s3+BFdlxcqdnne1pt+qspEDP
	xKqAYlauMX/XPxvI3WwiYDXfK7Sf5N4qsL4V3TEUfErRv0QlgcQB1dqMhsSiB0Xx
	0Q2XA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jjraec4g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 22:18:19 -0500 (EST)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso297397eec.0
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 19:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797304699; cv=none;
        d=google.com; s=arc-20260327;
        b=I/tlWRzEFaTaJgKu+x7RYJFetPPTwthICJadl2t4+uQUddLo95lwqG/DvCtc1cXZ8P
         zaUH0Er8CgZ8xlMGRxHo+oWmWGq04XUbPVlbAmZsUrTBrWEUwVZXgUG3QA5+68PljjYD
         CIYWjn4AUFUjWgy8z85UGdEAxhi8TPMfNmjoa/ITVl6tZKUbkZ7XmQiQT8ndNmbX70NS
         jivb0bcfaxZ5Pbdrr1YEG77ZOJocBv3jnlULAtL4blkPtRG+STqw7ky0fBZ85lJt02Yf
         GUGpGgcAhIC6E7HH1+xkslfLuNTBn7cyB47TXohhSir0NuAvR8rRme9S3LhuyRfif+y1
         ZM6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ARGHobG5xhUW48uoaoEmiSEYvEXprIhN/XfoKhXoOig=;
        fh=aRUri+1LJW+yAXcvEhTBWk4ixNtDaUFpJzIruJtqq4M=;
        b=ax3Mc0SJrTyjxRw1tP1lHLTiqT6EPvzQfhx9vD3KEWr4C3Nj2uygO9iWqWa/0C0Xaf
         zDS8N+TcggUQNPNENDAhffvZNI176awMTA5CrQnX2HLr4AIUIJWUl9c2dICk5ojHPnAZ
         bjpXw7MnW0PecjAs0MU9Abfv1ckhrxduiXLc220WruXDrddm1AKm0z7DaP4GK5UwXUul
         tIwclfyoJHkoJAptpyGMLNDNNl2Yl6bjteuGGNGHgbTvuZKH4vkqMx8g0BSmOs4wbDXE
         v37YuiYwtmfSpBWOyVvLGR/xGB6QGV9+6yz1RBUBmKsQuvg4DxsKmWREik15K7yIb5VI
         r0sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1797304699; x=1797909499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARGHobG5xhUW48uoaoEmiSEYvEXprIhN/XfoKhXoOig=;
        b=iV8Eu7nsUN/KKflDjMWP/UdAWxVVwU4dDJcOI4fxJGt4bJFt6uCko1zCd7IySJq048
         8ClEuWkq/1GR+7F2RQRRZsOl95o+MQpfNSw69qbneG9NrBeO1QO+LOHJQmWSfLbKus/8
         R1DKWpzv4Je+R8YrkHvG7VRdd+hoUpMUXhNX3C1UC5xNjzCWnchVDpUW7zAjJXaIxvpm
         GTwHpCI6DHQGU2+T1rixD/Ho/ZHC2mbuG9BXO59NXfYC1n365fYcAQ1Smb+SIRE3772V
         rnjnMFJLfkmVlDb61s5H6VXUhVxK1zg3aeNbwoMFed38gsc2Ic6QTPJA234TWzrxdDT9
         J1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304699; x=1797909499;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARGHobG5xhUW48uoaoEmiSEYvEXprIhN/XfoKhXoOig=;
        b=GT5PrXhVrZpfLx74+g1bVWl2tk8ovcEH37YVNJXFWB29crlcd1GHHBDtqNA6OR9cgX
         /NARCO6mEzqEhFv1RpBnaiYVsSv/ptJHQHwiT6SHvrac/V5+7/EggUWWTFn3zItksubT
         09ROVUQYrtDV7L6BYFhJf6v4Iw0wBTozlCWd4sHCqSMtsLMVXrFjjYWbCGu8pw40DBd+
         RQN1CtYTN8SrF8Ay2q9GhFqAijsxgQlsaYLXfuw5R2SktL9OUQYi0YviIKWVIvqDfYkc
         cTWjP+3H0xyUJ4TxNYx/jXzRstdLHnUyDYhn27au/g8udxgVArZq2sm7OwTMwKoXfwlS
         NuHQ==
X-Forwarded-Encrypted: i=1; AL+hErFGQdTGt7dESdJzgSeL2hTTHYSA0ATaKG+XMEavkYhd/ieNFGovOtco6NmeIlSVSQHZ54NirKNqo5Mo@vger.kernel.org
X-Gm-Message-State: APuU4Z9Eb1QZcHoPjs6LITNi5XITZMV4pt0LIPhIEdekD/t2YpyZuqGc
	Jn8AeWYSCcl9rXe6yPj5+N9yNqReAjudMoOXo1Nmdf204Z5FNCKHZOJ2C7tbDLeoDLYvzr3ZD5g
	w5q+R4m3/CMKw5ETO9MVlCaWLuFaMcoLycvuxRAP70VaS5OamdSE7FWL5JOE7ANk7Tbz+N/u0pt
	WhdVYQhuAIFKhoodVGrIh6JV5u+f2xdZ+dtmo=
X-Gm-Gg: AZFdTZdTlEw/u6zyV2O8erbOf1Un1wCjs/clJs48Fz2e7QVD7ZoS9zIwfqBG6Tx9X83
	1by8pe3QkDhpSllD3ZkGkdol9kH3BExeBRtDE82LqgVihXWBXgANqyCJBoh2oeE1iJcw/HSylcU
	6bQfm959UUrrRWeHI5xOs6LBd9iy2NEIWkncsM+ObVBx+H0H6M85t8Sw1e1A==
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-389fc9245eamr8829308eec.12.1797304698575;
        Mon, 14 Dec 2026 19:18:18 -0800 (PST)
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-389fc9245eamr8829267eec.12.1797304697871; Mon, 14 Dec 2026
 19:18:17 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu> <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
 <259f855b-a05c-4683-981d-4c4aa63b16ca@clyso.com>
In-Reply-To: <259f855b-a05c-4683-981d-4c4aa63b16ca@clyso.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Mon, 14 Dec 2026 22:18:06 -0500
X-Gm-Features: Aa3M54r4yMRA9W_UmZW4-qGc5dzCR5wsIp6iT3TteAD81rkaMf6jxxpWoeAMYlw
Message-ID: <CAPqbLS0vnYgFOW3USeOzrMMip3nf=fgXayzdPOTdAHinL6BZ6w@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com,
        ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=IuuL47/g c=1 sm=1 tr=0 ts=6b20b17b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=R6YzIN_bpWbBo3jmtC1i:22 a=m4ctf-qRAAAA:8
 a=VwQbUJbxAAAA:8 a=aO5mbXLaXaqP93IcXgMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=j2jfHXP1PwAwKcBWPe_Y:22
X-Proofpoint-GUID: MkA3plsCvbKlbDHPBhYvNxdw60v8Bx-u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX/3yqOwZ40F8R
 KhrogUKZ+S4aAj953bN2gKXA3MwTYkFHeGvzI52rORwUI0d4Dw1ReYKzy692z1ErSDja7d20CS8
 xwYLdai9a9Ei6A7Hc2/nE6bsO6Ombwo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX1qXVZC5LOsf/
 lTnItYTje4adRFuWYWBl83YRp6G58cJ3iD5B8Os7cHaPa4bDN5VtWoF3JqYWP1GelJYJJ5Bkbms
 mmz+go7j4ucYFxpCxMCDham8MmAaHrXAd0U2PUeHx5vmTdngEAox5Y34iCn6D880+7G4ghfR6ZH
 awOrNuupVw7Uw3YUvlOJxfnJZ6MJ+9NS+rKXQtYuf6pIaqkOuPgrnQEB0DqGIfOEIpBhQA1UzT8
 w9TXg+5+314x0JuJeIFRiSuaQ45vzofmhBJ5Tf2k7t+ZtQ1zSK4UuaRG9OHfxvfs/nFlBQEOc9+
 t5QOeVx+xhbrOu2GXzpQiXCX9rB5ifDoowgmPthUXDAfEGqr2DJUStfjxoHnqnooYexgvK7cWsQ
 nC7xAkNiFyyT1QUOxKAl20j7O9Rs7Itv8MQJdhKcwtGwklFnDYWU6qq1s7CWoQ67LUyRuFzvDut
 ggk/12ScIl+0mDVLZCg==
X-Proofpoint-ORIG-GUID: MkA3plsCvbKlbDHPBhYvNxdw60v8Bx-u
X-Orig-IP: 74.125.82.197
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012

Hi Xiubo,

Thank you for the review and response, dropping my patch seems reasonable.

Sincerely,
Ka Ho

On Mon, Dec 14, 2026 at 9:58=E2=80=AFPM Xiubo Li <xiubo.li@clyso.com> wrote=
:
>
> Hi Ka Ho,
>
> On Tue, Nov 17, 2026 at 7:37 PM Kaho Jiang <kj2864@nyu.edu> wrote:
>  > ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
>  > small for the incoming middle length. The receive path copies that
>  > many bytes into the buffer, causing a slab out-of-bounds write.
>
> Thanks for the report and the patch, and no worries about the Cc.
>
> The bug is real. I reproduced it with a fake msgr1 monitor that sends
> two AUTH_REPLY messages, the first with a 64-byte middle segment and the
> second with a 4096-byte one. The mon client reuses monc->m_auth_reply
> for every AUTH_REPLY, so the second middle is received into the 64-byte
> buffer allocated for the first one:
>
>    BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x96a/0x1950
>    Write of size 4096 at addr ffff88810254d600 by task kworker/1:2/2520
>    ...
>    The buggy address is located 0 bytes inside of
>     allocated 64-byte region [ffff88810254d600, ffff88810254d640)
>
> However, the same issue is already fixed in the ceph-client testing
> branch by
>
>    5d2e1e3b4ae8 ("libceph: refresh middle buffers for incoming messages")
>
> which carries the same Fixes: tag and Cc: stable, and makes the same
> change: when the reused message's middle buffer is smaller than
> middle_len, it is put and a new one is allocated. Your patch does not
> apply on top of the testing branch because of that commit.
>
> For the record, I ran your patch on a mainline-equivalent base (the
> testing branch with 5d2e1e3b4ae8 reverted) with a KASAN kernel against
> the fake monitor, with middle sizes 64 -> 4096, 4096 -> 64 -> 4096,
> 64 -> 0 -> 4096 and 1 -> 65536. It removes the out-of-bounds write in
> all four cases and every middle segment passes its CRC check, the same
> as with 5d2e1e3b4ae8. Without either fix, the first case gives the
> KASAN report above.
>
> So I think this one can be dropped in favour of 5d2e1e3b4ae8.
>
> Thanks,
> - Xiubo
>
>
>
> On 12/14/26 8:29 PM, Jerry Jiang wrote:
> > Hi libceph maintainers,
> >
> > I wanted to ask if anyone has taken a look at the issue? Please let me
> > know if any issues arise from my patch and what I need to fix.
> > I also want to apologize to Xiubo, I accidentally left you off in the
> > email, my apologies.
> >
> > Sincerely
> > Ka Ho
> >
> >
> > On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wro=
te:
> >>
> >> ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> >> small for the incoming middle length. The receive path copies that
> >> many bytes into the buffer, causing a slab out-of-bounds write.
> >>
> >> BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./i=
nclude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/i=
ov_iter.h:332 lib/iov_iter.c:197)
> >> Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> >> CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g66653=
9eecdf4 #1 PREEMPT(full)
> >> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, =
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> >> Workqueue: ceph-msgr ceph_con_workfn
> >> Call Trace:
> >>   <TASK>
> >>   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >>   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >>   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
> >>   __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
> >>   _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./inc=
lude/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197=
)
> >>   simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:5=
21)
> >>   __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
> >>   skb_copy_datagram_iter (net/core/datagram.c:535)
> >>   tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:285=
1)
> >>   tcp_recvmsg (net/ipv4/tcp.c:2955)
> >>   inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
> >>   sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 =
(discriminator 1))
> >>   ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
> >>   read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/mes=
senger_v1.c:964)
> >>   ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger=
_v1.c:1245 net/ceph/messenger_v1.c:1417)
> >>   ceph_con_workfn (net/ceph/messenger.c:1576)
> >>   process_one_work (kernel/workqueue.c:3495)
> >>   worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >>   kthread (kernel/kthread.c:436)
> >>   ret_from_fork (arch/x86/kernel/process.c:158)
> >>   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >>   </TASK>
> >> Kernel Offset: disabled
> >>
> >> Release the existing buffer if its capacity is smaller than the
> >> incoming middle length, then allocate a new buffer through the
> >> existing allocation path.
> >>
> >> Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> >> Cc: stable@vger.kernel.org
> >> Reported-by: co+a9f1a2fc804a2921@bugs.sh
> >> Assisted-by: LLM
> >> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> >> ---
> >>   net/ceph/messenger.c | 4 ++++
> >>   1 file changed, 4 insertions(+)
> >>
> >> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> >> index 212e7797f9e4..ccb650708663 100644
> >> --- a/net/ceph/messenger.c
> >> +++ b/net/ceph/messenger.c
> >> @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connectio=
n *con,
> >>          }
> >>          memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
> >>
> >> +       if (con->in_msg->middle && middle_len > con->in_msg->middle->a=
lloc_len) {
> >> +               ceph_buffer_put(con->in_msg->middle);
> >> +               con->in_msg->middle =3D NULL;
> >> +       }
> >>          if (middle_len && !con->in_msg->middle) {
> >>                  ret =3D ceph_alloc_middle(con, con->in_msg);
> >>                  if (ret < 0) {
> >> --
> >> 2.43.0
> >>
>
