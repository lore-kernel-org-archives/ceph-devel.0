Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276615;
	b=KAyf+IKzoLcUsiQHojfBMk7QDTwYB4fdkq9nTigwitDyNnfTq91ngtykaXARQgydPNCE
	 kGxgctobLxA8DqLt9Ci0PhixibiBelUZe2rVVDde86Jw1LCbRnGVJWTx++i29EuewKEqK
	 RY9v37ADbmRe+Lx5dmjiAgyo4L1HQVmGm/Vy51lRyYFkMR/G5GVbN6i5mEnxI2cTx5hAJ
	 ekQBX0JNHlxEyjLr8tTO9uOMW2voMcuH21/iDU5zFPnyeK1gpCMM/qJAkZEsZf06Lvzbr
	 lWfK+46VV1sXEJt/PiNw7C3qOcKCNvnxBaYpqYOOlVGq6UbDEOoCGFtMjIa2Uj+92fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
	b=DzNcvfwQir4WwMOqeQ2iNflbd42mwrtrGnEgnTl5F1Dq5oJXFpaSJyCkBWu7DSaLLvWx
	 OR6Q3vYHwRiqd1EwI8W+pNmZImZFF+guevCbPAmXMmxmBU4BmLdgz4C36J4CRGFPwPKSy
	 oiVN7NhHTInW6+jkaNokgKeif0R+yIYZhejoWdz3VKKh/QHho9jBjbvOtjqTPHnjXGn7o
	 c7GBHieQMgHdnczQAi8SPGTYwfuAHy+yjg/24xAxT3Rn3dXK18I+QQs1styKI0Iv+0IFU
	 ca+vKQgwz+JQxn8yZGm7LFlYSIvFIaxyWvTkFU1Y1EPiCZU2YIWSm/6Wp+IBWRtQMaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA631606A329
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA631606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z
Received: from pps.filterd (m0562594.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEImWkv2296079
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=3
	wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=; b=jA14d2Nqt15+13tc4
	XOpfcE7BNufX3MYZiIg8dnBUaX85sb5npL/IudtypiybIXp/BqBJk/DeBo8KRe9z
	dhLLVcvL4IL2BSACVm9aZqHYKxP1dYAqgKFH1M3RTKtnkchj6cdgrMo3m/1B8SMM
	IUZ6EE67uiA+FmFLFjeUURzHXAkM9kPqfYtc/X4XazHNASp1M1rgKmDctrc2FmJv
	XTNRFhjz0e1IvKst1R219wVsb5P4n1d/iCR+o3PFY4mc8pJAb0gm+mchMejj85m0
	4eFJ4ZKfjas2Cstc344q3K0GgLFlXZoaG3Ie3IMLuZkfkNkLXstlQl2HLk+rx97u
	X01xA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jjkec47f3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so5335943eec.0
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 11:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276607; cv=none;
        d=google.com; s=arc-20260327;
        b=qYmq8kq4HSIe3/1jeaqZrJ0wjd0RI5BUF1zBixUi0NaqzthihkQVVTA4iD5Fh+iq7Q
         6BpH6ZVnP7CmfA12FCjwaR/K5DipP/CDPmOLpblLrfP2i8P+ka7t1eFZN/9vgBHNjB+P
         9VzVrL9OQTCG5SPcpBK7PvZpfrsMCgFh5ziA2UsbhllMIGCCuMkir0w+I2+DakQ9iUoi
         u5uZDZz3uUxZWKyDPLuP+/cd8xQgQFsaqINrYZV9dmXCMfvMvLbt+ZTE0wahfUt/Q4aB
         +cZqeh7SU9BgYXu/a2pwAE0ROHY84NslqvbYboBU7oKm9/pq4kyxId0LSZbqxHZeZvKM
         XyTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        fh=4Z/JfA9HzFcXv74fNFOig7QTQszLCyK9XJSXPxDAeOE=;
        b=Z7FM5zng6HFf5WfplnSavuGR+77f2kFva1hZIPRDHAQW6w1Y/MJUqVLKmXn8LbqX0m
         sD10hKo7eS9joyH42Ct+cL+L9HsLSkP0/vvSFuR3BUmD4qKrtFVpVJ2DWpZf5HdfgZFy
         HkaSQCdG7KtwqiyIeZet41tIWw1auRUAK718idKTYnzFOxDjPS2pLj7nbyGLsbPUh2ZN
         69ywuxdHsvmkB6hOkNJ75I6IHcGxP0AxByj/nw2r360ijl30lfIUZ5ubhz6SDsdon9V+
         CstTRVvWWlZPsPb72Ca+LXa3Um6M7httLJD1xotILAwij5a8jydbStvaQQGeKR/Znzpm
         RV2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1797276607; x=1797881407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=bd4eXB4zmDNDOIPGj3oCCNuCyiddvgDbuqvSoVEyYT/o2hGVDIiMKRwzd9PFNBwgN/
         Fqx5OevsFPcMSYF9iByaNfdsirf8EuBNQo1xRx0saY0H9OKTMTIuYlG9UNEVXiiP35Xm
         oAzkxzbzhjFPMJ9Jsx82TlK/rfPL9z3JHLsCPBC4fg5OWIxw3BRBNrvGBlLnEG0DCR4t
         ub484zMGi37J3UnRRP/FKB7pS3pSDZ4zK4woE7quJ7MdL01I65x04/rj3+ApkX7rjyAl
         necDzprsnu3ovwPCa5jS5CYr/qg2vrKuyEqrpZRxRlQC2RXd7LZN2Ly8EFGSvdJBDGjF
         YHwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276607; x=1797881407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=O+LdQCZ7jAa/f5308DoXWqNBJN+032bPaTsiuqu5PTlH0yL7R2iEouIh2j9/F/hlh0
         jMXHBgDRe4pEJXhzxDQyIAuIPG5EMmH/hZcCPkjgYPeRtFNLJjIHey1V7PbI3UQG2a32
         swDr2WG55LrjTRpeKYp+8+BizkWi5Tl0oMwPOa/t0zZAgJZefJE/RJaib75KII+DVDMk
         lAh48XwMP4fSb7zlOiUNjLpZlCXJyzieSyAoxqI8QN7KiKSmcgKFAQ60qz4Zogq+S+Hj
         jk8K3FDtlNa/Ejmey8h/uX7tXg0njHfiLP2FAAAD66w0UAhuRif/Mns39DG2s8qmq4my
         lVwA==
X-Gm-Message-State: APuU4Z8UaeAn6R6EpYQ2NIVjpcgbFKjrTqDF3xGDEozLiTQ/HKuT+E0b
	qY8m74XGsRF/6e1/lVI6oin8M3IsA/LIYw6IIdUBJq6EBwvbCbY/xygl+MlK2i/OIDqKEG7K+8C
	UHg0IQ6N1OR9Wk5yNhR8BjD2KYxofAQpJ4ZHhsTPXvTb2nwo3KTaSuWJB5kvNa72VTMu0CHtdCO
	uuIv/eKbE89XsHKhmiQ65aoOOjQagdmdoCDZE=
X-Gm-Gg: AZFdTZdlk7ATorNUjpyHFb8D9P/9fwloZY5WgCXjZBoTQCl2IueGeZ0+R5YtnpGPReC
	s1/2Zq9aG6pNbYdqXokKPayv/DaeYzXKGsxQcBbIYPLQtZahDhKk1NZ9vOw3xULpjOs8IIes0FZ
	cdKafgyuo2zn+SakNJh2bK43bu+r/WkPJ+J+aaEZVG+BBetwtgFQzQMbZd2g==
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr7296633eec.16.1797276606462;
        Mon, 14 Dec 2026 11:30:06 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id
 5a478bee46e88-389fc93a7admr7296589eec.16.1797276605676; Mon, 14 Dec 2026
 11:30:05 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu>
In-Reply-To: <20261118003641.1069010-2-kj2864@nyu.edu>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Mon, 14 Dec 2026 14:29:54 -0500
X-Gm-Features: Aa3M54pW38lI35cca0MoPPnCOziJYty6yVqBjdqwl5I8t2UObkH0JhIfkTS3KRk
Message-ID: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com,
        Xiubo Li <xiubo.li@clyso.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ik226wObAx3nbwW4OeYPodj9UioRrc3H
X-Proofpoint-ORIG-GUID: ik226wObAx3nbwW4OeYPodj9UioRrc3H
X-Authority-Analysis: v=2.4 cv=PN6aavqC c=1 sm=1 tr=0 ts=6b2043bf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=Ea0mjXp3HgiUWvWh_zl4:22 a=VwQbUJbxAAAA:8
 a=4CFy9H_cbnzWbeAVNBQA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfXx91ACJVU6GZw
 KUHFm0ra8/MNA6XpeiyYpB6Li2JrrbvIKzhr7jxVP6U4AKkHzpwG7CIRk/1znhnSuZOlMH+nHgd
 sl/+vRCTGR+tIoH5FlFBgzRDyK3qjQA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfX7CWQFC02yO2E
 4WgZwZRiHlSEYkx3sC1lCBfAFoKiTlhCivqroFSr486hwQN15VsaXd+ketCSxyYopF7g6b/FXVN
 iOvnbWT7F/9aCRb5eOD8wajFN8B/NN/Z5WsVhqmedmUbR+xtDkEqJ5PQQHCv0RLGv8AzzYaT/+3
 O/q5XJI+OuHgvspidm+Ro6hCejzKwR9abH7FoRzIOo3X4oF4pm4HAfwx73SwtDtpL3b0xfNr6yx
 e/dF+bq8hZg7HMLOUXRYuuE7fgVhOhzEPV+Ud7pTNv4H8tS8TTNMz+a1ciBw0btLneVZiMX4w4G
 bjJ1yyQpZLGdOyDz6TPMHLSyaUpWDl4w3/RXCKTQQ1VFETEWUZ6j+Ze9GEYlwM6d+l+cvpyXVny
 ceEktN8xs1WOeq4jsrEqR58QEmN98To2fGrtKKqf6ujz4o3Ma0kjnufxGIke5Zf9ds6m3Ek+/Jo
 Qj34hF5W8GHBCQf6GZQ==
X-Orig-IP: 74.125.82.197
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140077

Hi libceph maintainers,

I wanted to ask if anyone has taken a look at the issue? Please let me
know if any issues arise from my patch and what I need to fix.
I also want to apologize to Xiubo, I accidentally left you off in the
email, my apologies.

Sincerely
Ka Ho


On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote:
>
> ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> small for the incoming middle length. The receive path copies that
> many bytes into the buffer, causing a slab out-of-bounds write.
>
> BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./incl=
ude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/iov_=
iter.h:332 lib/iov_iter.c:197)
> Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539ee=
cdf4 #1 PREEMPT(full)
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 199=
6), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: ceph-msgr ceph_con_workfn
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
>  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
>  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./include=
/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
>  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521)
>  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
>  skb_copy_datagram_iter (net/core/datagram.c:535)
>  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
>  tcp_recvmsg (net/ipv4/tcp.c:2955)
>  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
>  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (dis=
criminator 1))
>  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
>  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messeng=
er_v1.c:964)
>  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v1.=
c:1245 net/ceph/messenger_v1.c:1417)
>  ceph_con_workfn (net/ceph/messenger.c:1576)
>  process_one_work (kernel/workqueue.c:3495)
>  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
> Kernel Offset: disabled
>
> Release the existing buffer if its capacity is smaller than the
> incoming middle length, then allocate a new buffer through the
> existing allocation path.
>
> Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> Cc: stable@vger.kernel.org
> Reported-by: co+a9f1a2fc804a2921@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> ---
>  net/ceph/messenger.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index 212e7797f9e4..ccb650708663 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection *=
con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> +       if (con->in_msg->middle && middle_len > con->in_msg->middle->allo=
c_len) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle =3D NULL;
> +       }
>         if (middle_len && !con->in_msg->middle) {
>                 ret =3D ceph_alloc_middle(con, con->in_msg);
>                 if (ret < 0) {
> --
> 2.43.0
>
