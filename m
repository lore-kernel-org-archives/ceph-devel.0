Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089746;
	b=d1lfkQrzifUyaz+8AujZKdc6Mj0P9wgfXokx9R74Zzcj/UAQXMkI77vGjL4XWLDFOYfj
	 /+hMEqLXwK9pfTil1kis0nP06PeWnCfeUW+zTutWrufkCSmOaUaopi07SSkMUG5A8a6Gz
	 e6kR50IIA48O6Xal0kXpeFq2DZ69d7rZX2TO/FVOwQQRRoRdm5Wh6gIyHl3bd0VmyCo4o
	 40F+j+oA9il2JLU/v41Tt1twDpxeDD3VsVaG5QKGQFmMdMTBHtUpjRRv0RNGSWNG8TTVA
	 dHXSa2iaSQXM89qMo6T13H9e4mN44+OD83FH9xe7aLEnhm1CfkHFxMVXzoHeQbJdb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o8rQv4l9tQ+FgXiPhyXIdZAxLDsSeUHTJtwXnD4RzU0=;
	b=ia3mAwnQ1tV1jHKvJwWCZag/CVG5lLyzx8fn3EWhDxIuWZOOaBdWvoW5X2dx8fnf92gs
	 DrgF70kAWNJJQGn7H/PD2rcfZpAMUJnu+1ya6klYS8EbM/QnFSPuLa7KsfR782Zcv+ua4
	 Emz8IEeH7wXXDudrfj6Uri3ugCPL5nSm9lOTdFtuWE8SqCAFYbR6g0SjQ2FcKzUMq+W6Q
	 6q22/EpBKJG9wX17fwXG7DwknXSmXIeFUI6bwPEQMVCtINFwzkc7jIpghJHWvr/occt5a
	 t/MqQf8KoQM4Emh8S1rMBPzdTBKKOm2ewrE34iClomR9SJN0V28Sg4Y5ica+uJGr1zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=QQU2GvwU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E9B606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=QQU2GvwU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so15856945e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 21:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798089744; x=1798694544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o8rQv4l9tQ+FgXiPhyXIdZAxLDsSeUHTJtwXnD4RzU0=;
        b=QQU2GvwUnohcaDAuBnsN0vTCrYr3Q8hL4nzennuxEvXUrBjVebUjvBqSKsrPeAROcc
         6LOHojOemiBD8LFU9wYnh81n19sIoyud2HyWKnVkEk/n9YG5d/FqrymHm583MJ91zPoh
         6etzOdX2/phRyyYMsa1SZA56Wi9JFEjJK082mPnUpgUALA06RvlVa1GcOlVnAeRxxdWz
         bOb/jCs17gmaRGJvvJ05wyf4JbA8oivORrd7xLFtpIKTSySJlfdynuax9zTKYkDWF1xX
         OpcjxG8FJShMFwCExxLG+F8xmqKZSHRxBXn198l3mEH7sQiV5VF1WbjMM5tsCPKB2rZA
         R2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089744; x=1798694544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o8rQv4l9tQ+FgXiPhyXIdZAxLDsSeUHTJtwXnD4RzU0=;
        b=Tupb3F3JwAn1y+LoNPccDdBewrK3xJKo3ypvsZTC05Jtghhw6MAPUEINx95KRdqLS/
         M6nHhIEw7+Ot/mXlebgqeYiOqdBcsXY/Eq30qnLMPTwYDMCXJGlWxFijG0TfZcG5Bjjo
         hsfOFMWIlmpnhXF7B0WY66u5wxkaJ3WiS2d2r/fpBTMPo7/+6J18OpUEvZZYF43VDPy0
         5qJXaBN1rB8Ulx1hDf0+WlOKWGeR7zIjj50OrTqnojo/cccLSTqE+zP9+BA1w5LsVQ4O
         mNftausoa57H2P+wG6nHYe5InkiDSlrK+b5HCWC/M+TXBvSGYTDaSJETyThVGlh55m6A
         3Giw==
X-Forwarded-Encrypted: i=1; AL+hErHFFh2/rHWEANOPZb0MoO9SUiWjbvBG9UVU5nVZyIzHKqKuwAGcwRFOAZT6ARt5Xi5lJl5i5CVcucXT@vger.kernel.org
X-Gm-Message-State: AB4q+uELKr/gFFTwNavwHVJzkOo6YfPG3tfJvb//KGS1i0zwCp2D1vlw
	UEJ63rbq+Crdpob5xv+2e1s8BZsKF6sFcjY6knHAq/oNFeOUTLeweLM7NLUWwH48Glw=
X-Gm-Gg: AZFdTZevWzS+x+Zom3BREEEIWoK/5zXAv0oS6w/ek8lJzrwYp5G+mrcKaYutcJJWa60
	zFUgVqRTES49aJfZnSNKG5NJ/lNOXwctFmX+gGNcunFr+t92ocgemouYa8xeH9K7hFe63Of2cTd
	sz3Sy7QWFb0iwLTe+XClI9IEJ1fCtosj3IwMwb8p9yXpbdsnceBt4AbDdnoz3kXIDSHy7q+INIK
	gnP0/2K+NdRxjtIi1g3BaK49sXaCQGk+51GW2URSAqmRqetTmNoCGseAP4Jlpd16r9FJZ4MMHgs
	Q8YD7Sau69EvkrW8b8RqGvNARhP+SGeP75pEKr1T06lzTybYnceJcX3d9l9x+HbSQPoXtTcbhq/
	eQS/63SbOF4xHVFcTcsvJ1p4AbOZ1JbSRbGveyQgKIq5C2RyqLirMHhoCSe+1/0AkeJP5Q/i593
	KVzec3f104i04J3Ipx+xfwrzWIhu8H4np+Eg84hDLt7CsewajKaz9la+juSUxoe2lpNymnY4+dF
	J5BFMUfSAaRyxL1XjqLlhNsamkeJDSrM9brXVSdpbqLjhFw7iraotupUffTq8p2vOJhqH+eR5qx
	EK6o0NUoIIyQWUxe9jo1V+SlSRzT1mlr2wQSympjsSgme29gWHLG/3NG5+FE9PuvFNnGx50Mob/
	XKONv9L8wqTClSBsYfk2PLdlHM2Eq5gsAlckj0B8DZ8VwBAqDQIgzIobUspo9GGDqtVEw9C43wj
	A/2KwqZ08=
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr137280705e9.15.1798089743872;
        Wed, 23 Dec 2026 21:22:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm90406585ad.48.2026.12.23.21.22.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 21:22:22 -0800 (PST)
Message-ID: <249a368a-adea-4a2f-a22b-5d42e031c835@clyso.com>
Date: Thu, 24 Dec 2026 06:22:16 +0100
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
Subject: Re: [PATCH] ceph: reject empty MDS reply trace when is_dentry or
 is_target is set
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261223001140.1211223-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223001140.1211223-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026 at 08:11:40AM +0800, Zong Cao wrote:
 > Reject replies with len == 0 when info->head->is_dentry or
 > info->head->is_target is set by jumping to bad (-EIO).  Empty-trace
 > replies with both flags clear (such as error replies without a trace)
 > remain unaffected.

Hi Zong,

Thanks for the patch.  I tested it on testing (52117d176e39), with
fs/ceph and net/ceph built for a KASAN kernel against an unmodified
vstart MDS.  A test-only hook in parse_reply_info() drops the trace of
one chosen reply and sets the flags as needed:

  - LOOKUP with is_dentry + is_target, with is_target only, and GETATTR
    with is_target: testing oopses in handle_reply() (null-ptr-deref at
    0x0-0x7).  With the patch the stat returns -EIO.
  - LOOKUP with is_dentry only: testing oopses in ceph_fill_inode()
    (null-ptr-deref at 0x98-0x9f), as in your changelog.  With the patch
    it returns -EIO.
  - GETATTR with is_dentry only (no r_parent): testing does not oops,
    it hits the WARN_ON_ONCE() in ceph_fill_trace() and returns stale
    attributes.  With the patch it returns -EIO and does not warn.
  - Unsafe MKDIR reply with both flags: testing oopses.  With the patch
    mkdir returns -EIO, the safe reply then completes the request, the
    directory is there, and nothing stays in the mdsc debugfs file.
  - Empty trace with both flags clear: LOOKUP gives -ENOENT, the same
    with and without the patch.

After each case the mount kept working and umount and rmmod were clean.
A regression run with ENOENT, ENOTEMPTY, ENODATA, EEXIST, ENOTDIR and
EISDIR replies, a 1513-file copy checked by md5, a rename loop,
hard/soft links, xattrs and find after drop_caches gave the same
results with and without the patch, with no "parse_reply" error.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
