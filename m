Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886251;
	b=vNn9w44gBpc2qfr0Y7SIw5B9dEjAcgQ+XoYMX8lBmM8hyGPbk3QK3LhjLSZB7b8SHhPu
	 DVqKmi49WNBUIEIyD+0HA7zX+N2qQD2MEk9dujMFPZ6c/DVie05s1TlTTJvjHKtIk4e6c
	 yY41aME3Yd9WtXAkgOTgwpt1ZYMQjLkRHp3gSFeKkAlSYMWkRIpnlFKh8zx9uYKRFOdir
	 u1OlUPohto8b2Y6eK7kJw7FEzQNXqZt676pXJDhexS5P3Gxx6T5FHpDmTeCrRV010LN2w
	 W9h6w2mxukVkLeXq9C0J9qXwTDODb44Vv7Y/M9HS55f3I4fDKLhO/x1tEE1a/9ZyWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DAl4qVgvGhZGXkr7be5N1rNSPlKdU4LmXr1pHLp4Rhk=;
	b=wXGYFZkzw8qpFW/kQCTl+cCpsy4mJQkpvTL7frCQZS/Ktt95co3LPlvfjdLYC0bCb4Am
	 Ow8wdvRpLYhHwfI6hyRzJ2JxLe17ZbYoYHDfVOrhV0UvVRO6uwwlftlz8RP1bjQS5QhYV
	 vXZJpZLCqqPBy9wix/Ha9gT+Xpvl6PYFkqSFaAfw4TBo8lMQ8m+dkC1GuxObM2z6eDe8C
	 zwoOqADzCA/Z13Stbj9URrQWAQk+ig8w2v6IN1RQO9iZcM4GWB83EwpY/YSYvd5/VIWpM
	 rwfXvopv68a3SsXWRln1850updYo4RzbShsPOInXGOXd6UQ+8GxDVyXfChG1jbzekTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pQPpWyEG;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A7B606A31F
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 10:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pQPpWyEG
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce28383aso5736941f8f.1
        for <ceph-devel@vger.kernel.org>; Sat, 02 Jan 2027 02:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798886248; x=1799491048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAl4qVgvGhZGXkr7be5N1rNSPlKdU4LmXr1pHLp4Rhk=;
        b=pQPpWyEGo6v+VLlq0S52k40eC93Vgh9RFdGyIWWbdkDXXnwsNlsCHN7OZxOJU6COiq
         ry68vBYpe7vRDmTMlr19SVGdPvT6XwzF8QBD/ACrUhQN0zW4fpKxlMlHauFFtN8xvCkX
         bGbKBQ674rdx8Hh72omfrnINbWspaJkkRJF+GbKMYiHiCf/rOZ+F9IyPPmvOEqZWODQ0
         UFEi8vrKqoAkMQbTKuSfKbCMPFlTAd8KoQMwEXOwpIUry+g1di1052BtaaRcCjBAur9I
         A53hNtxEVZSaFQxSUz0vuAjQ6sYBiDtZmZBACg7l0ii5eoxwBd4r4Gq3Nb6YtTwhq3gE
         9Kew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886248; x=1799491048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAl4qVgvGhZGXkr7be5N1rNSPlKdU4LmXr1pHLp4Rhk=;
        b=uU5iRcQnoUtDwfQn6Qle2px0PattCh3NmWsY//VUUBVS+iuE+BfZFpZ0mBc4jRc7Wt
         3dCtiu0fe/CQxxkwuVYdOoFLd/JwhtPMA5oEGC80ZMt2IncWA5IQkdewfEPuU4E/su9Y
         B0C7ci7S7AefFBqFWYLCl301L9a3Z90DDIip/P9/y9N+C/OAJ7JM3pCMajjpSM+w9bdQ
         5XRZCv7WM0Anv/2itG9wvz3SMTdE3XPfVpWjbHrjTPRYcVzsEtwEkpd+OSoXOSIIHcBE
         EIpK+T9SP3hdNMh+0qJqbeSb3P1OeWQAJKSBmYz5w70efDI4t/NyuD4RzhQh9GSdPngq
         ywbA==
X-Forwarded-Encrypted: i=1; AL+hErFHxwvBz10FU5l9RyBRKCk3xaF8RUdbDCMuPgQp4jaa2VVInXyJF2P0HpQIXJwgb3njt4AXM1KZYwfa@vger.kernel.org
X-Gm-Message-State: AB4q+uFJhZXzo7IIJtaN42d8sidgqtEsTMoZ402yYBhhWLFCfBFJUl+S
	+L6SEPZkKkUkiP/NzImZDESrquQ3LvhcCqApy47P4LaUkYF4i6HX7oNlsJqidCTWEQU=
X-Gm-Gg: AZFdTZeW9aIg6wZ7Yco650bqmXB9bVRy71QFXqykkuwBDFmf5CpWkt5Qm+pyxFaV9X6
	SaLd7NubWdYogNkcD3Q+JSDclqkXbUvOaPinfPA3YSbgso0Nf9DRGyD9UyQ044NesmRCr/BEa/v
	jPl4du92MVBRb9XPYAAC9LysKSRRsOcQ2weIYXvQE2iB8PFozAZ9VA4JpYWb8WdTtdXwJg76fm5
	Bld62yaFdpevW2OQhDfXHC033NBo44LFoq18nB3SF6VDuFk5FtZblEmbr3Mr6UqubyxgfFqhJHf
	4+txeq0VLjp1Qs+LFcLIn/iX7f+KLDgx/JuaEBAchwrn+xnS/y443Za4QToZeRocNf4hsKq8e+i
	/Bp8tcxqr9bt4pYBQ6X1UIxj8OF2/W4RVnwjsmCZk5T3ieDyPjtRs+UIkER77z6/pnoV7kr9KvV
	cYBmkIwua/zMBbkJNeYKNlB1n/hQ6nPbJlcDEaG09SPb1Vu+yJkIZLZnzgCEtOQGSjvpHSF7+Bb
	QP+7FkbpNuQJOCsglbXhfmhJjW5L/7jlJHplZwMl+i30iLmDsk8vzrqKSpdfNWK9jlSTYshAzQo
	8sfUoxTlTArBdyrprsWkjNnCiiU/iBiz6NTv67vHjrFgoLC8nV5mmQIkwtCIzrz9wkGqh3cvTm8
	QhygZ
X-Received: by 2002:a05:6000:2405:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f177e7c4c5mr18823985f8f.11.1798886248600;
        Sat, 02 Jan 2027 02:37:28 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm62940174f8f.11.2027.01.02.02.37.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 02:37:28 -0800 (PST)
Message-ID: <3b59709b-6d80-4907-b098-fd147ea4bc9b@clyso.com>
Date: Sat, 2 Jan 2027 11:37:18 +0100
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
Subject: Re: [PATCH v4] ceph: validate file layout from MDS replies and cap
 grants
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <5ea2df18-72ec-40b4-81b8-375b05c4f773@clyso.com>
 <20270101122202.296729-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101122202.296729-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for v4.  The files that cephfs-data-scan recovers with
stripe_unit = object_size = 0 can now be listed, removed, and used again
after setting a layout.  With forged bad layouts, all I/O fails with EIO
and nothing crashes, also with -o nopoolperm and for inline data files.
xfstests shows no regression.

Two things that work without the patch still fail on those recovered
files.

 > @@ -3466,6 +3470,13 @@ int ceph_pool_perm_check(struct inode *inode, int need)
[...]
 > +	if (!smp_load_acquire(&ci->i_layout.stripe_unit))
 > +		return -EIO;

1) The recovered files are empty, and reading an empty file needs no
layout.  Without the patch, cat, cp and "cp -a lost+found" work on them.
With v4 they fail with EIO, so copying a recovered tree reports errors.

 > +			pr_warn_ratelimited_client(cl,
 > +						   "ignoring invalid file layout on %llx.%llx (su=%u sc=%u os=%u 
pool=%lld)\n",

(in ceph_fill_inode())

2) The pool id is dropped together with the bad striping, although it is
valid.  CEPH_IOC_SET_LAYOUT with data_pool = 0 (keep the pool) then checks
pool -1 and returns EINVAL, and "getfattr -n ceph.file.layout" returns
ENODATA instead of showing the pool.

This on top of v4 fixes both here:

--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@
+/*
+ * Without a usable layout no data can be read, but a read at or after EOF
+ * does not need one.  Returns 1 for EOF, 0 to go on, or an error.
+ */
+static int ceph_check_unset_layout_eof(struct inode *inode, loff_t pos)
+{
+	int ret;
+
+	if (!S_ISREG(inode->i_mode) ||
+	    READ_ONCE(ceph_inode(inode)->i_layout.stripe_unit))
+		return 0;
+
+	ret = ceph_do_getattr(inode, CEPH_STAT_CAP_SIZE, false);
+	if (ret < 0)
+		return ret;
+	return !READ_ONCE(ceph_inode(inode)->i_layout.stripe_unit) &&
+	       pos >= i_size_read(inode);
+}
+
@@ static ssize_t ceph_read_iter(struct kiocb *iocb, struct iov_iter *to)
  	if (ceph_inode_is_shutdown(inode))
  		return -ESTALE;

+	ret = ceph_check_unset_layout_eof(inode, iocb->ki_pos);
+	if (ret)
+		return ret < 0 ? ret : 0;
+
  	ret = direct_lock ? ceph_start_io_direct(inode) :
  			    ceph_start_io_read(inode);
@@ static ssize_t ceph_splice_read(struct file *in, loff_t *ppos,
  		return copy_splice_read(in, ppos, pipe, len, flags);

+	ret = ceph_check_unset_layout_eof(inode, *ppos);
+	if (ret)
+		return ret < 0 ? ret : 0;
+
  	ret = ceph_start_io_read(inode);
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
  						   layout.object_size,
  						   layout.pool_id);
+			/* keep the pool, SET_LAYOUT may not name one */
+			if (!ci->i_layout.stripe_unit &&
+			    (u64)layout.pool_id <= INT_MAX)
+				ci->i_layout.pool_id = layout.pool_id;
  		} else {

With it, a file that is not empty and has a bad layout still gets EIO for
reads and writes.

Thanks,
Xiubo
