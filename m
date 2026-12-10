Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930922;
	b=hIif4K4I7JmbVrLciNTYDe3PXR/N99oRYlQErkLClVwDngHF9h0CYmALB8oVqqZ3WT/b
	 LizYYdzQh7k8HhyYdz9xrEGo57Whtpnj1R8zJXiGlMPgvMPHnTnrLupW0pIwYuYyckbcX
	 BvRrLETxK8CV2r09spp2Rg/EiZ1yTP9T155hyG74yTRmpQ9l87ppZO/Ud5Tb677bbjVIo
	 pNUfZy40rtJdDpIW/HNtbSOTA3Ssj4hjwtf5FH4273pU9OIqM4t/UChhDfakRu2jhzSJ4
	 WpRoeyxAjxUeFTymIjXFJQqKzt+zyJfVrlmYiHeP3LRczARficN2F4BAMTTWHybT4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930922;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=h0Jwi38aDNJBj2cASa+sM00Z063YgjvMvpeTrIffAy1bI1SfbpFfXLk5bUhcszClr7S4
	 Qf8I1AGYeznDfKlF2Qn6eiDnjyMFnh9DHwMSOI+1PPk+MK5oyBK6z/KB+1dfrF3R5+pG3
	 pfSLqq95MvBPN8NofPKDTIytYbn27oAFait/mtg/aIwjhBV944ZFCk05p9L+k/k2bUhwy
	 KSmv6gE8tgDe+Un+FW3e9WcNtBSk5bbRB1Xwl4VY3PedwfCC1Hsiwy/X3Npw/BPUXu6lQ
	 LNKGVYpLPlk1uN2Z40BflUQ3vaCbqbrAG9VQVCurLZYABq6depkLLilCEHf4Wj5/pdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC08606A33A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 19:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC08606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930921;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=ZcNbYHJcAdw7ycXfqEDDZAbsfW4rTVESP6yOory7t2UQBoExWbP3L6Qw9pgvVoaBoaIf6u
	Faqy1cRn7vxAHD9Sh5msVX3ALlZ6qYK7jvzq3OUx5BGRY2Y6vC9O9ntFOYtJ2AjzYmmwA8
	CYn2IplYvx3Nfn1KHY6a6FQvUenTxvQ=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-CCtSxPqJOL2FIxCyBjaGMw-1; Thu, 10 Dec 2026 19:28:38 +0000
X-MC-Unique: CCtSxPqJOL2FIxCyBjaGMw-1
X-Mimecast-MFC-AGG-ID: CCtSxPqJOL2FIxCyBjaGMw_1796930918
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so44095685a.1
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930918; x=1797535718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=gWSU4V5S77OFgqGBgAUytue7IT+eZ0MA91tU/+4s/DKST7MwyHx669U2CJOYY/6WU9
         qac/P+RPML1dnCiscvKzE+3dgNx+REOI2Rg93VgK1mofpvIULtqGai8zHn25wnbjSDmm
         8wFXtYsbujyhD3pTUMVgxBkVWjw+3LIq+k7/K9afqX6+oDnEXRQ/bzQboNJX6v37tWnG
         dQTVyuM/6CIu1l2HFWR9TDS6mPMDk9A8DawnxF4eYhIQdjA10Z5SEQjEkbOJaQFdU5S7
         +QGVPbggxwHRt5nfG7nrYbeHAfralFDWP+LqlxoyGDYlvhf4/qZv2MULDwiabhYp2YLN
         tk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930918; x=1797535718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=ArmhPCDpx+JJjzl3Zptsm7PmI7Y8qk/ex4d5EG5jWQlxqrH+cAQ7NTyLb/1QHOtlo6
         /G/6TP4/RYQfrLm7HxXUvQccqpDrWvW0dJ9PWbFSYAr5zuF+lx3O0Hk4IFPNAUZbsBXU
         XdflOW7d/DNyfrQN9PK0NgqrgyRKH60KAHtK+TcPJy0Qsrse2DvXlEXp8KZ+tewTISWE
         pGsxOVgxHp04nthuk6ohgXztWc7Z25i+D0UT142ECPAaMq+wfNu5luCNf8iPWRqxh9zF
         D0Lo4Uvm7xbWTdGoBlYN14fRhMSkjPpb01Ft8Y69tjrYLREv2wsnzxtdjIziujWJyPsj
         /38A==
X-Forwarded-Encrypted: i=1; AL+hErFI6qBUoak0KGOdYlt/c0fIA5Lp5sznBhyNbONW+lEEb3TBEVcnc5TnMrHDRLo3Z/Q4U57GaXdWZHBT@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y7JYH0RDMrSQ+yYLuO1tw2mZ8oWefY8nbbzHUSSuVjOCoHmdo
	g9OrNtRA2SyeZ7qzU313l3Bwc+Nc3wasQTVImkDKEOZFvPO1May/WgHkGo68Ay9sA+gjCzWFMYB
	L9WbF8FkwcXUQSSidFokUBsF9j8xoKgP4odjLFyhKswICvmZC+Oc2Yr+G7e78FMv0tR7i+p4=
X-Gm-Gg: AZFdTZdLIA4naAQ4pVynWUNomkyZQbyjv86F6GP8Rx8RQkbzMt95vjCGiWPX+O6Y45F
	RaeFay4/sxoxAVMYC/SAlVkdZZ5sVEkT+lcOel2tTPG+MA85l2MmyXyofsQASrNA9aNQ5ip6gC1
	+x35kiVXV6b8yV/myaZrCjjGumlRieD1Zt/yOnMKn0respNotODsBPLGOut4CuQJPfDPLFHIpVh
	mEAI29wvaE89VfzhdsLhUH6w7L/jeIj7CeR1+RF8DowBg5TilulaJxkFsGJkq+blkJdpzFnmsg4
	Hnxg3KwMhaFwnqq56jdoheb8RMy+NCPV8YemB6nGwrP9xl/2gOeMQQeYE8Ijg115ewlbvXRia/F
	F3eCxTGLmn6/HUIHXvmd27CGqa314dUSOUSSdWZBqHr3xsbDd3V15LDH/cytiaej+RIWpKGSsL3
	tR5FeytF/X+h4bsBhlSSjqfcnoXdsqd55RkUpohXkxm9RLUmGFVK2r/cW9GtkM3cbHe3yZFIGyu
	KRs4ghngrCrEjadqbuIRIk8CiJg2WhQCDvTEPIjsLKzea8Tvix7
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2868385a.6.1796930918026;
        Thu, 10 Dec 2026 11:28:38 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2864185a.6.1796930917582;
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be2555sm37235985a.12.2026.12.10.11.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
Date: Thu, 10 Dec 2026 19:28:34 +0000
Message-Id: <20261210192834.3124437-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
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

The new CLOSED fallback in handle_cap_export() drops the source cap as
if the export had no peer. If that's the auth cap, the inode can
still have dirty metadata but no cap to flush it. fsync() can then
return success without flushing those changes. Please preserve dirty
and flushing metadata across the handoff, or report a writeback error
if any of it must be discarded.

Closing the connection doesn't drain an import already in progress.
Please prevent it from attaching a cap after the final removal pass.
The map handler also needs to hold its session reference through its
last use and recheck that the session is still registered and not
CLOSED before moving it to RESTARTING.

Thanks,
Alex
