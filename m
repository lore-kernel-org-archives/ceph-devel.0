Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846367;
	b=hg1UwBr9nwIZWkmGq3utSH/NuChhuMiJwRqgnhu2cEKn+LEUkYm3aSbJestLVismTx1W
	 6nVrMOh2QmVtqpQuEBWvB0GJC6ABv31aliNGO7Kc6J8/o+GoGzc2P3wRxipBsJJURLiv/
	 ciuzw/mK/Kef/a2s8lx0I3wi58oixRvZnitCSgGYPyzUj6AXyd4ri+7PLoLwSZNtoANnx
	 0pkwqhZoEAb3eoVzU+rZWbYr3J+5Sz/PYzVhW3lyWJoIhGoPMlP8KZDyagPcTNvILNx2n
	 DjY5yIvLTkqky/oClI25EOnkz/3xwszFwqKbLp5zyI6aCAjA2GwZvo9/xoXU2AH5SlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846367;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=m0rCdfi06Q9NVTA9xDcj3TTXSJH0x9kmND5390lmiIV9wcs0O5IBEdsvkczZdCF8Uvf1
	 A3v/KVRkExGl88rRYXBQQ8vyEkYmzsOeIyiRkd6O/N68BDiqCEWCTwerbDduPpN3w9hzM
	 CqgYZPVhhfD2YS5bDAPD77WwKvWAGpYERzhNmcs9weinpkTZLyM2iA6tweEgYPwYBi4Zj
	 Y2LCA7GmYvmTW9joiS64b1PznXCBdZoL56QIppW241F5OExbZtLHZwgUUtpy7pb3nBtg3
	 hJh5hKLH8M8lKh7UehPlGoviVCSaPD8OkjYevB8kxHUwbSLMjlKQtfsCaXPeYIf8HyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB57606A31A
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 19:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796846366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=MziqiGGP9gWOVZcFlChCiy4yq8sYutG1h3Lw+Yh6n5LX6CZBwVK/0aboIyxKarqbMwmYjU
	KmwlCloy6WBRx/cBDtr1nZBzXCQXFR2SrAONFysRVhBxyo3zN8ZdrvFkufevLio5u2dpuW
	UACWVOhJPq298KFNU4kSCoO+o0qUXbA=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-320-WPlo7aXCOvacr9cwxj8qVQ-1; Wed, 9 Dec 2026 19:59:23 +0000
X-MC-Unique: WPlo7aXCOvacr9cwxj8qVQ-1
X-Mimecast-MFC-AGG-ID: WPlo7aXCOvacr9cwxj8qVQ_1796846363
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5581cc1d81so134278966b.3
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 11:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796846362; x=1797451162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=YyTGiONwNj8ZqOawbx6bu/UGXb1hTae1SzsQMnSmPt1ctw0fopXtPWcR7et8wqn6m8
         gc5L55yuRVNZmLXNvQLwDQyfFE7rMjtqOHdJlRTJR1FOaNMj+WvXZWb9PE9HtouK2RkS
         6V9iQUMspnXSD7h7iSpbquzeNRtzWcG4VovW5s6ZNp4bjOfYbt73NBXMqH82xQKSbYrp
         wgM51feGBHR5clcPdgRlU3Xu/k6HXzcDhy2IzsQXX1BPlx2c04GDLSeeackaOKvFgPPj
         KaUcFUTEeUh59pBOihzNDz19M92dL8/Bf5XLWuYtjRsgcEKpYJDPg19y7vaUO987XUcN
         PuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846362; x=1797451162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=K+Z731jXl0xzqCB96grcNWqQZCVMLzUFuxtufeFt8Q/6JvqjOELNKLyI7yWHZxYgh8
         YMPB1ZFlApwL6cUx3veZVTFHzh7a1SDxnytKMVQrasScbJQRPDbEmQetR6WayNxsoDiL
         egUVgLxWLcoeEb6J2ppccpGV+/irTzZk5TZ61A8pSLtqOIkOgHLFhei0SGZuDMX3C2VQ
         taY8+3IqczvZRaqv13sAnrqpHjSTiionCSfMKS78scszoSyA/uyPlh38KY5TZJvg6ma7
         Wg5i3Wxfh2D7u47CQ7qLqQGHuL7aKkEpW2PB1ybtbQm/BBmU65uiWhBI0uYahL4R6qCA
         Xy4A==
X-Forwarded-Encrypted: i=1; AL+hErFZ+IkOFMAh7rMyTeZA5qvDXlGWxJdx+Iy2Yt3EftWHeJL/sqFYmE9rq4r6ne3hgn3W5DneEFX9IOsp@vger.kernel.org
X-Gm-Message-State: AB4q+uGahis11EODHHqooSp8M6UF1b5gnRbnPiXJBcQaaaHD3Wv8o+9O
	i1FriqPjhhqKVizHng9D+Oq36INIh2rUjEDxG4qHPk57b1VHQ+n6tmYRzg3+PLpXIYmcWiK70YJ
	c5MyiWbGogURJ0BuMBz/71YPqH+ai3Pry9ofvCork1Dwc0s6o/KSzuaUE0tv/gDE=
X-Gm-Gg: AZFdTZd2C6/9n2gUNfZeENLhk8p1I/sBZxZuWZIRrhYyoyQTT/98EZQgmPweE9Pwwy2
	4syDzT+oeL8/TD1B1Flqow8tznMNgDDcIYqUEfgb0bETF0ME6nAkILW8eyhaUjJmOV+FNS+EqOw
	p4qdTwLXCE2AMOCJYQ+L8gtvi6noPcSRPg6cl7QCOYNrP0oD45mKi2cJRgUu5dh8fVQfx165n9O
	UrEkb0PS+s34rytGLfMGAsMJRjVpiz28/x8vI7N+OCJ91+3tvf69atYYTQ3YUSYLA+QD5wjfTlT
	Fo/Pn8Tz5vCleAomp4uqk69tJjF+IjzkOK3NYE01z54wXa6YfPQsFIn+gIJ9m4JjHXD0sSjgSOt
	iczrGW7xRIpd/b0RUWQEPoIf1GZ2YqF9u2l8xCzcMi109VvW7POClZAvS2kAsnwPmkdh5QxxvJd
	DDNqcGm6taI184pFX9XrDVsUqk0PFTfQTe+QI95RuFRI1iozlcZYCKvnCSwa+f8zlkxMg91vndT
	9IRUvenDBQvbK6KjzOoaGLEPGjZiv42BCOzABuSRICi5eulUDe3
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217915766b.19.1796846362588;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217915366b.19.1796846362291;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm19618366b.3.2026.12.09.11.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:59:21 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Yan, Zheng" <zyan@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
Date: Wed,  9 Dec 2026 19:59:20 +0000
Message-Id: <20261209195920.2815958-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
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

Hi Anh,

Setting parent_ino to zero fixes the leak, but fixing one field in one
branch is too narrow. The snapshot handle should start out fully
initialized, regardless of who supplied the buffer.

NFSv4 is an example of how changing one field can affect a caller. As
you noted, nfsd can reuse the parent's handle buffer for a .snap lookup.
Changing parent_ino from the parent's inode number to zero can make a
Linux client see a different handle for the same directory after a
server upgrade and detach a bind mount there on revalidation.

Please zero-initialize the whole struct ceph_nfs_snapfh after the length
check in ceph_encode_snapfh(), then populate the fields that apply.
That still encodes zero in the no-parent case, so please account for
the NFSv4 upgrade behavior in v2.

Thanks,
Alex
