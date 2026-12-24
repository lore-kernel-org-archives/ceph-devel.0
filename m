Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147637;
	b=A5iorolndpvgw12Xlg4vflJF9yiJsYCNSjgVsHm+aGydjYFmHPoLjrgC8TypHrdPtPPH
	 2gkiMtHRP+kU6EHVIWvabWMcSkmWdixL5O2jvcKdekjtTwvX66ihrLa/sFMh4q7r36g+6
	 oikrQUjGdXe+WA9G07ZRNYN6C24IoMoyr88rW9S8BldWD3FzNv9BtsQ5AWXMctE/kP+BF
	 YESuxpImnepeoBe6MYjlb5WDpm9jPg8mVSPI4EWkvmjBRMKfT6pBgqpC6YyOdtG3+saUl
	 jJUlhAVz64ziTL3r6zRs5C4iu4Kbj78CPAUZNSqkoFSDhpuOuuutwYboW5pLQrp3SeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=BvLBio1Kwc+Y2rsyxKiv3OoTEkY7BXBhz7mLciehNYY=;
	b=IqctMwoQNWHpw9COHnbxRdQvJZ4xLlsyxKNntkGqwnrTBbOfQT03g74ZZ+cTYto+3d4S
	 K7CQyb32tDTFTzAzotSfsCazFx77pYIr0svhyAtCeJgv0494meDQRyqgJ2iRyBsq6NDw4
	 AOHzdbdFY9e69Ek6eOaf8J9MEpm1Q9x/F+YkSucXQpXjSXtJsBl98ot+0DC+AWmnLyFsp
	 IDlPuguCEfBMlXksLMJqyLzTeMInkfH3MldUVpAtI1KkL6ppEIto3dF8LOzRUIP5DagK5
	 gG1cY8gjiQca65Yse3VOxPyS29DpTOFAbWcWiVA9L14ufZNJ1F4SkuaQJsVrFDdS9vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=QqdtPkKl;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=aazl89k5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
Received: from mx0b-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D284C606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 21:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D284C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=QqdtPkKl;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=aazl89k5
Received: from pps.filterd (m0355794.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKq0Md216194
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:27:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=B
	vLBio1Kwc+Y2rsyxKiv3OoTEkY7BXBhz7mLciehNYY=; b=QqdtPkKl045EilwBR
	YN6dVCbBCjKmysFSxwUggKTKa1qCaw9d9pVLp50/OWBzOQINCs3kej0/7OveZuGo
	QjahGbf+/hmyE6NTY8fTCOc7Z+ScxxWP+VK/R8rUkJS82df24pOpYh1L1LTWgM+R
	mq87Dhew6zG6Xr9IRm27QT9r67W/46I3BFG32ZMuXHUTnTotR43c3W5OW0YoZGdo
	geARdC9URkV/4gjygnPOnB791H8EFBNroEk6ENzGYG8Wf2V1o8OC9l/CLAKWoRTC
	zfwG27efGGuOGrQqywe0DHjlP8yPnwURj1TWl1LPLLv5roZsU9g5XwDq2j4BtfX3
	Al4TQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4js4ujmqqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:27:09 -0500 (EST)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d06971444so2618583eec.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:27:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798147629; cv=none;
        d=google.com; s=arc-20260327;
        b=oYWzQFCx0Y7zkO2yAdeULkl3hECU+RAF7WljMyT9T0vxnUKf7Z7tYzj/Glyj4ojKxg
         JbjV1gNZhohj/uB51dFbH8IkCiiFSA8KOcLdeKB2EWNmvYPI4ALiHBkTMDzoE1KL7GoN
         66+UHLogkanwY9AY/CX31jorFX0MAfRo0sKKbX2tLevfv4yNgN7jHPjO0aE6qQLw9MsF
         VFvvLJgj00ySjRWzUXbrnVgNlXTy8C5jfvC0JmkL1ibwz+FbPdJhz/3ny+uAQWuAErV1
         WCZqvGUI4Wert2eVoA4/YBo4TcFsWg3XTfVqkVV0ZF3iD8CG0ZlUjA9vM64KLBDImxbV
         dTrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvLBio1Kwc+Y2rsyxKiv3OoTEkY7BXBhz7mLciehNYY=;
        fh=abXmpo2gIF2H9eecLr+kDfTL0WgFUxGjOjdErhzdrHQ=;
        b=jWJuSbB3MJx9DrkwlOKQQI7hHAYCuu8T3fAPMn2rqh8QyYl/sbnOOmv+bgXcWmZyye
         3VkiZ0oaICQq4h0YMX9OnCk5bILamS3QwKEdBMBRgEc7Uho2rBorle9kwF+ZkJWAvL/t
         lyEySJVRCTCaspuMm+clsBSRL6Xy+7dbWqdliQ5yUS1bB8v898gbbZeXfjC/gkImrakt
         sWlgQkPgqE45AOuHXs1zTKt9xF4ZjURzZzKLhLptS1zb5L3I8l/og5tJkcGp4unRfQSw
         zGnCO8S2fQ44DtSsxIGed03fTY0H0kTUo366+Voc4OdLSk/9L/jCcj6Ibx9ljmwhg9cU
         gO+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1798147629; x=1798752429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvLBio1Kwc+Y2rsyxKiv3OoTEkY7BXBhz7mLciehNYY=;
        b=aazl89k5CAzP/0iJF7mclgGpvfjpmYnqMeZ0waKdagW1gvAmv24+enUHkgU8ulUCLV
         CLx9ZfjGWpUYdhXARohChfw3gi2dPClzwizCEkuSzCBIM6w8ESf+FSY68/tYYaWbCLdJ
         v1YiCuch6hiK1nR+/9lkRNzv3Ih5asByQAQ+nKjCH7sqwG4vcBdzHZ1AZR2EcTKUkAUP
         V7acbnyGphwK9YOigXXSfkuIeSetNUkd8GGoVdCYCvtZruWsIjTlukAPMEs1A/TTVzuA
         NV6iOn286h3Ovfb0S60X0jmh80k9dwqTAiSGk3xpezVsZHrDDku2CVZDLMd6VKX/BaCS
         vvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147629; x=1798752429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvLBio1Kwc+Y2rsyxKiv3OoTEkY7BXBhz7mLciehNYY=;
        b=QUZYRaDQXzGFvX4gax6wZQ+vSWn+bwvQFOzDgxszJ3+PeCzdfRIoPl44SeOmY6KyxB
         g0kpoVuqXFoCGDJpum47zMi/s7tx/RAiIYdSsjPzS0xaF40O7elA0orwVD4XimABFFw/
         8tfZP3AHT6MDwXAZ4eVK/VUWhFA0IOLkkgfoFEKKCuraHcnHuqmmvRRZNUSgcxnLh3VN
         TS5QeecIAgKZVHRIIi/OPmWvZd9OR8ZXzyoEQeMVvRXmYUUBra/FkXxYfJHONM46Cm0g
         8H/zOEeaJxaAQqNrp+HHJiWljfvD++zl4VRbCy0gyRrAP85MMljhw5Fwwo7EJaeQMGRd
         Wedw==
X-Forwarded-Encrypted: i=1; AL+hErFHSilWsgvKfJ8ot2yP1lSNxrUwSicaSgUob29q2eQa4MHxUYoZHt77KV6yoDDG/EGb+HXiTb64iKEz@vger.kernel.org
X-Gm-Message-State: AB4q+uHohusfFlzF8Nwe0ZzuT500Rs/bSzjmJ793GKwkvQ/JGghn+jiZ
	vN13hQ/vAHdQHEoUsBxivpxnrZU0k21/mfIOBFH9C/B8EkOqbKyLcJRh+f7TlH+vuU28BKvMJgF
	XmeUU/Q3QOTkYkBVbty0dbd0EJfE5N3XbTMzfdfMgZWIL0ts3hD9PkPS1Ltv67CjeTucEZAOkbZ
	SnG/RjHgLBSBXevjAxnxPZdMHitGlVikzYzr0=
X-Gm-Gg: AZFdTZdnVk6Gve9h2IfX3jMfUUqkaDTKpy5atW60Qe8FwqMizof7WVZdPZMFbqiCX5Z
	X6dC4Zbwua4clDRNQ1RyLEI38WIUmMM60QT/v0h9d89rl7nQlmI95hPE2FmVGWRoFd+wVgVfcpx
	8SNow/bSuZV7r+6J4bqZxin3W3Ago2hPToGwLR8u/+bEoCSYJRevd1IiQG2XDkZN4Oidtf
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr13210447eec.10.1798147629046;
        Thu, 24 Dec 2026 13:27:09 -0800 (PST)
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id
 5a478bee46e88-38b27845c59mr13210414eec.10.1798147628413; Thu, 24 Dec 2026
 13:27:08 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202045041.130195-2-kj2864@nyu.edu> <20261206205635.1575372-1-zong.carry@gmail.com>
In-Reply-To: <20261206205635.1575372-1-zong.carry@gmail.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Thu, 24 Dec 2026 16:26:57 -0500
X-Gm-Features: Aa3M54pga51KqQQB3FGI80xJxueJPwFMXdphgW0Zkca05TsC4vuyCi4kUjFHgY0
Message-ID: <CAPqbLS2oxdv_DeOyh3VY9GsYRgE3t3jJaNJUU6kt+7JXnU-u1w@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>,
        ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: JDx0n9ouxmjETKRRxAdVtmg2u_8Cw_vO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfX2r3Pnjc2cN8K
 1UzCXvfr/as4tfS9GzU4EA8x2oJVv3hdTVrGlp+ajwq0HRYwSrMFAFcY1C1iQWHtA9+2lozA2XM
 XYMJPvfZn1A/EBRoNa+GLz7mFIe7dOE=
X-Authority-Analysis: v=2.4 cv=d61gWhjE c=1 sm=1 tr=0 ts=6b2d8e2d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=A3cO9-ABBa8CDv30UOuY:22 a=pGLkceISAAAA:8
 a=301riHagsDrMF3TDMFgA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfX1maNl5Ycef3n
 le17GjJi6Y8S/oY8b2FA/Wf1rkYwcqCnarYoBE427UcWgRoo0tAD85cDxpyW6mwQDWc420ZDBAX
 gk/EEBp8O3jBmvQpvpcreCfAOkqrld6AHV4ymN9r7/qv2GybaXsGsFDCQ5P6M9j1Fw4jh0UtGOJ
 0+oTvIMDMFi8Ryeb/9RSUpRDABFnzmroJmu4JlTXRG6/0/xzgh00GVxlAnYelwy4yJdFcrk4fdT
 z54n0iuU8g/tdpNura1auJv//hEhxJkqPJ0zWLr5alg45RzOJNsVrn88jmjLbFa+FuhQ9Hinshw
 I5THDu5wREl69M0+UtrCe4lHnpL0kya3udxq3uHN7+z5afs6PKo/cTxeqPFkE2AfpsopBCU0/Y6
 bEErxg7TmfkWsIVWMda7/NTetX/r+jw0Toisk11CUValjOl2aipJb3c239UQKhcnPsSQWNDBm3f
 uTORAcndANMX58iVinw==
X-Proofpoint-GUID: JDx0n9ouxmjETKRRxAdVtmg2u_8Cw_vO
X-Orig-IP: 74.125.82.197
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 priorityscore=1501
 impostorscore=0 adultscore=0 bulkscore=0 clxscore=1015 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240085

Hi Alex and Zong,
Sorry for the late reply, I was busy with university finals. Thank you
both for the feedback. It might take me some time to understand and
fix all the things you've raised. I will also look into the KASAN
report Zong has provided.

Thanks,
Ka Ho

On Sun, Dec 6, 2026 at 3:56=E2=80=AFPM Zong Cao <zong.carry@gmail.com> wrot=
e:
>
> Hi Kaho and Ceph maintainers,
>
> Adding another data point in support of moving session teardown off the
> synchronous snap/message handling path (and flagging a lifetime hazard in
> ceph_cleanup_snapid_map()):
>
> During protocol fuzzing against a Linux v6.19 instrumented kernel
> (commit 44331bd6a610, KASAN; Tainted: G W from the preceding WARN_ON_ONCE
> at snap.c:1337) with mutated MDS snap trace messages, we observed a KASAN
> slab-use-after-free write in atomic_dec_and_lock() when
> ceph_cleanup_snapid_map() frees a struct ceph_snapid_map that is still
> referenced by live inodes:
>
>   BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x24/0x120
>   Write of size 4 at addr ffff888109374a68 by task mkdir/905
>
>   Call Trace:
>    <TASK>
>    atomic_dec_and_lock+0x24/0x120
>    ceph_put_snapid_map+0x3f/0x260
>    ceph_evict_inode+0x2e8/0x890
>    evict+0x3c2/0xad0
>    iput+0x79a/0xd30
>    dentry_unlink_inode+0x29c/0x480
>    __dentry_kill+0x1d0/0x600
>    shrink_dentry_list+0x134/0x680
>    shrink_dcache_tree+0x100/0x5e0
>    d_invalidate+0x13a/0x290
>    lookup_dcache+0x13c/0x170
>    lookup_one_qstr_excl+0x2a/0x250
>    </TASK>
>
> In ceph_cleanup_snapid_map() (still present on torvalds/master
> d14d00a5fea1 at fs/ceph/snap.c:1340-1344, reached via snap.c:1186-1187 ->
> mds_client.c:6898), every remaining snapid_map entry is moved to to_free
> with RB_CLEAR_NODE(p), warned on with WARN_ON_ONCE(atomic_read(&sm->ref))=
,
> and unconditionally passed to kfree(sm):
>
>   if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
>           pr_err_client(cl, "snapid map %llx -> %x still in use\n",
>                         sm->snap, sm->dev);
>   }
>   kfree(sm);
>
> When subsequent dentry invalidation evicts an inode that still holds
> ci->i_snapid_map, ceph_put_snapid_map() performs an atomic decrement
> (write) on the already-freed slab object.  (We hit 2 instances during
> fuzzing; we do not have a standalone single-shot reproducer yet.)
>
> By inspection, deferring session teardown to force_umount in this v5 2/2
> patch avoids triggering synchronous ceph_cleanup_snapid_map() teardown
> from handle_snap() on this path.  In addition, ceph_put_snapid_map() (fs/=
ceph/snap.c:1281-1286) already
> has an RB_EMPTY_NODE(&sm->node) branch for entries cleaned up while
> still referenced: if ceph_cleanup_snapid_map() checks
> atomic_read(&sm->ref) =3D=3D 0 under mdsc->snapid_map_lock before moving
> entries to to_free (and defers both free_anon_bdev(sm->dev) and
> kfree(sm) to that final-put orphan branch in ceph_put_snapid_map() when
> ref > 0), neither the slab object nor the anonymous bdev can be freed
> while live inodes still reference sm.
>
> (An AI assistant was used to help organize this report.)
>
> Regards,
> Zong Cao
