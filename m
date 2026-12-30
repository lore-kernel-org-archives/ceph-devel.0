Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635099;
	b=kDqzBSkuG6x7tIhS4LTskuIgjhbxJX9x+4fFgu2XWyqQVEQke3BuFI+U1h54zd9A/m2B
	 TDMje1EcWIYW0N2+8Rq+N5DJriFW21OpCC6/G6H6rVd13/dy9kMwOpxdTBiLebT0B6rcF
	 dsgyHI07AuQXpJHS8/Bnf7XDqfldZogEds0yZT719EVOxqe+T+zG7o4KpGMleM4FhyJq6
	 NbAgc/Igf7jHkqfoL8tUmgJ0Ykz7Jx/HBs3HyAEoqsqkf/wgh6H1uKYE1P2cwPC81Nx39
	 9yJlx1gFejht/SluMOganVWxREWO6utTmxa7fbmTL4w8b2lcrEOFVe8LjFhK0bMwIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=UvEJR19+JFewupEXnNKGedgKacjDAdVR+IiVfWlbVyA=;
	b=ZTZtSGd8HhcM3F/I3UHeqFwxtJqoVxp1K3P2nY6OSWcEdqMxYUnYEKt4Dvq38120SmEn
	 WpCuZyW10239gXyYUaaBbNkCiwySVk52LGzazGKim9hN2BQchlVLACQA1e+ER4hRj93PT
	 Y+468zZHKP6HiKKINmA1nuRxL5w7EcUKQ8/OepwVcqBTHZnFmM06sucyJsvjo+c6oEbDL
	 LnsB9GgTuequ/n9nEbo78M6Olhp5e1BSJE3nQzqFmGv5mFDf8MTcuKSPantk8OhQLCivT
	 pd15GRW+SsbyAjOBG9+6T4qb65GnigxWr6AzeIjQYELFFijKf2u1+rTdSrl/oATJtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HZD0xlym;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594DC606A31F
	for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HZD0xlym
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4301628f8f.1
        for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 04:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635098; x=1799239898; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UvEJR19+JFewupEXnNKGedgKacjDAdVR+IiVfWlbVyA=;
        b=HZD0xlym2Hjp5zh2+wAOXl4dxc6aKWidMJzhC9YYkj+nCQRpKuL3Ssu+gHIuvI0Ign
         nhHEcsTgiwWr3aqhC3fS8AddCQdY11fdIEBo2OXHwEfyMRBH1GOCCtsWD2nTGQ7S3DkN
         3obJgPtWF2B1kke0uvXEuURTRIn+2F8QTlmzudmQUEwYNuoS44Fj0c+jEdJ24omK1WST
         HnghOpkRrkIF+p/+NIoEpGMLqUK5ZOeT21bG0zuwhbDTpiITg4eweJ1RxHA10T/7DARk
         wu9f2M8XIfPBxlvl4Azx1bMXyZi8UAOljbqyu5nNLIhonbJK2QD9LMwyfb/9VFDAg3QJ
         V8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635098; x=1799239898;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvEJR19+JFewupEXnNKGedgKacjDAdVR+IiVfWlbVyA=;
        b=bCxUJECIR0FHUVhwL+sjz7f5RnXmvPUPaA7xnyP0V8uv8bPJ2cprtMd+wjXsf8Wm6X
         EOUAfLFmGv/s2zQJ5Gq5g8g8PL2LHSbE0uBsawXeqKkNEneORSlYxjFmKIu2Cmn8TpIO
         Kiyz0oz2eFDPIxeYLNMAJaToCpRvRCdVquqvwDeH1TsD0+kBdb9IhTjLB3NlDKFjDoBd
         zPIOi15u5hHDFtFRI7507o+aHm8docStvIk5snTpCkcpDqGr75LCb2UqCZrbIih46pO9
         D6GCVC0t+fpiLrDUcGtFEANYIrQ+Z5DK6p17KsXj5aMu5m/HzS4SgqMdIxJac2SbZeW1
         FSzw==
X-Forwarded-Encrypted: i=1; AL+hErHBq3/bZaQ1oeMKdCS7jt/9GUjFKVLoMFAqvqf8FDAmXYvFb5R3xghfmCvFvc6RoDPI9XzzTfNzmoEc@vger.kernel.org
X-Gm-Message-State: AB4q+uE0odOFUCl3uz9IIMK3Pe2VaholzDpAB8RVRTSNpSWNZpdECfTz
	pVI/rg7uclS4sJL9SxI1abSByzRcVWR0fwKSwYsKAHiY+mmBQbMfs1/zY/CKOoZDS9U=
X-Gm-Gg: AZFdTZck5AC93hHiy9sjlnP2J4JCbcrGQtBGQrubNIltiv+sV4pq2X6ZrvrrfjmgxKZ
	MwnHUCpfcBEUcg8hJ4OberXpzkm7vEqnwKZ4joRNfjXRFfLPs9sfBNwgvBdfRS4egL1pOj+wWMp
	CRF5iyjQdCbpHdVrrDbAhpaoq58u4tJiMjSL5+eUsggUth18RUse44mT5d1ZYe6dn8hGsIywIqW
	3qu7he6zLynl2M+17WXT2r5bHSCWSR2FMQPSj3fYxuZfkOdH2hDMlF7Aeh5reYSMm0l3Drq4SGD
	g7DmbKoykwPcAhPeSa16qCB8i+twcqt14hZsUjWCVXarVacocUYodFIWKvmmgNVOgrrtG2227k8
	ztx09Jx44jCQVeSInfux1iN+Yj60LoEEwRwBRYkiwYmk+iwI9H/hvr3VxzbSUMf5CUHhTyswqfh
	YnhwQON3t/CctBU+IlauV/4UTUkoAIP4ZUoWpe6rxOfRCGAAYq18gydQF3gTLXzsiJ/1+LAwVun
	vorEhsvqn3J/U1TR83O9bAgIBKrESm+s7Y4vC5AGhTCIikz5huNfAtG7lC6sA0Qat0DNOXyZZPN
	i08z8qyZVKGyExtWIyPSEeH9AlHNuwHb+/SN5EVP
X-Received: by 2002:a05:6000:2085:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4effbcba714mr40747056f8f.9.1798635097471;
        Wed, 30 Dec 2026 04:51:37 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm42180442f8f.2.2026.12.30.04.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:51:37 -0800 (PST)
Date: Wed, 30 Dec 2026 15:51:33 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Subject: [bug report] ceph: print cluster fsid and client global_id in all
 debug logs
Message-ID: <azT-VdZfKlScuxwQ@stanley.mountain>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello Xiubo Li,

Commit 38d46409c463 ("ceph: print cluster fsid and client global_id
in all debug logs") from Jun 12, 2023 (linux-next), leads to the
following Smatch static checker warning:

	fs/ceph/dir.c:745 ceph_handle_snapdir()
	error: 'inode' dereferencing possible ERR_PTR()

fs/ceph/dir.c
    731 struct dentry *ceph_handle_snapdir(struct ceph_mds_request *req,
    732 				   struct dentry *dentry)
    733 {
    734 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
    735 	struct inode *parent = d_inode(dentry->d_parent); /* we hold i_rwsem */
    736 	struct ceph_client *cl = ceph_inode_to_client(parent);
    737 
    738 	/* .snap dir? */
    739 	if (!ceph_in_snap(parent) &&
    740 	    strcmp(dentry->d_name.name, fsc->mount_options->snapdir_name) == 0) {
    741 		struct dentry *res;
    742 		struct inode *inode = ceph_get_snapdir(parent);
                                              ^^^^^^^^^^^^^^^^^^^^^^^^
ceph_get_snapdir() returns error pointers, for example -ENOMEM if
ceph_get_inode() fails.

    743 
    744 		res = d_splice_alias(inode, dentry);
--> 745 		doutc(cl, "ENOENT on snapdir %p '%pd', linking to "
    746 		      "snapdir %p %llx.%llx. Spliced dentry %p\n",
    747 		      dentry, dentry, inode, ceph_vinop(inode), res);
                                                     ^^^^^^^^^^^^^^^^^
The d_splice_alias() handles error pointers and the callers check
IS_ERR(), but when this debug message is enabled, ceph_vinop()
dereferences the error pointer.

    748 		if (res)
    749 			dentry = res;
    750 	}
    751 	return dentry;
    752 }

regards,
dan carpenter
