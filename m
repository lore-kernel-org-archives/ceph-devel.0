Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651283;
	b=aq3ndLyRpb/lPo7qbg+art99CXlqeu+npEoRTyGPN/wu6ohR/DPwJ82RZi/XOzdxt7vN
	 tzlo5RlBMKuSNBpPxUw845blmpehK5F2s0ANrfiAdRpN6/X/LLQ1Ae75GptHGVJa5i18g
	 ClxugbIy7kqOTDKOQ1VtaR2zqhfYin/wJsZsudRuRSCUMt7JCyZvW1BgFzcptw8RL21mB
	 NtOA5vP/TNNysD5Y7RM8Nf+CGApEHNfXnsOTUVJjcNXOeaXjd9uiqAIXRxp3UHC8A0qNX
	 o23kwHB2ZANRL/tOe73Xi6opnD+NFLU3XXs4qe3CoOojLEE433TIph0EU9dStC5UktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651283;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=ry3+C8DiB6zcP9iBknbAoyCLoEyUYs5jjsxoM/G64AtLZ+iilFIJRjO87gEHrHgqOfZs
	 qbcnFzl7hY1rsol//cAeiIGQTkrtaKJbCCDgTun8N+SLJ6sZjHNUzLC6duw3NFX9+qCCe
	 BzaUbXf7rQXp8RwvH19PI7tGfAoHWgeD6DXe8I/irnwgDF3LemE3z0vx/27axZRZJNE4B
	 5vBuBCMGKKe1v/mK0qu66XzYgmQtSkCpgugQ2R99C2T7wPsBHdXT/he8I/8ony2TzBzTN
	 2M/+bIKJV/TdcagE+ayO7g6AWooVL0/TlSgvBECKDg5TK32YaVIjCCgu1sIX+6L5Nvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="pCAEN/5A";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28462606A31D
	for <ceph-devel@vger.kernel.org>; Mon,  7 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pCAEN/5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=U4FLD0Yd9hHKugqJpDzk90i/eb65YYAKiML7KcEKq/E8P/2FOdIRfDCUAmtIYcgURkYFp0
	kncsH5h3kOVAaaC2u2iXR0/IsJjgCdl8EbD31kN9J5dUPRDEqGqPe68Ib3N1bXmU3dOHqn
	8DjaV7A6dJ/KXLUwXmDkS69nO9Ui9s4=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-690-D3GjCQwJPLiyjV41r_b8Bw-1; Mon, 7 Dec 2026 13:48:00 +0000
X-MC-Unique: D3GjCQwJPLiyjV41r_b8Bw-1
X-Mimecast-MFC-AGG-ID: D3GjCQwJPLiyjV41r_b8Bw_1796651280
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a92c98adcso347474485a.1
        for <ceph-devel@vger.kernel.org>; Mon, 07 Dec 2026 05:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651280; x=1797256080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=pCAEN/5AQ3NC5vEYn54p9s4kSBgtsBDo6Z1j8kOBHjR70YchMEkM3o8JWtBnL3Ms9E
         tYgKlCQ3QUeCDZ95Yd75c+qEYrgVICoMBEewiSEj40idyoXunRgRMNKmwAJcYo+61Mkk
         mkDHlMcKt2VwMLaI+JbbCqvbeNBN6se1jQYHmU8BS6N8G8W/YGW1nB3ZikRgbNmYQX3x
         mIn1cMo5hpFgdhm67CLO0MTCFtaP7y5PY77BrWKqedQxtuuWP9uIMD0BGPYlzZSJzIfB
         mtBSMKVq0YY64SPTuiXto/5Ei+TRAKP0clr/qmDr4QRXXRtwqKmqLn74cUzyudn/dVSH
         VZ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651280; x=1797256080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=qEauHc6V+1t98nUW1ULpkeUhEH/d6cBTPvR3TjLga/e/muw/HtvNIH/UQifWwc0hKO
         LTmmk2i2YeyACMJx6f20/Hx0HQDDh1AG4Dqa5Ax9HHK18uXCSy6gSkFh/M04yuePZzv1
         d5DZsYzTMBmME7NXdLqae4vgUpchp8v0Y2g2ayUgv+m567dgLpd2+yRROFBthLnMem+7
         0nJB5m9UgSzxmxYuHrjh/aj8OSnJiCpgZUdX+XuSJlI4CfZpyOfzK2fRVaELEE7UhInl
         TxkSPC/bZ2PgGsGys80vyM/1ikiXR0TCl0PrjT2yzeeCmoq1VW6XC+E7aSZha7dks4uh
         zw+g==
X-Forwarded-Encrypted: i=1; AL+hErFfbx563TyIPypF1kwvZuoHBONDiKdWarlNZyyFBkRYs+8jtJYvScxT8SwtPgx4OJxtA6csqIgn2UpP@vger.kernel.org
X-Gm-Message-State: APuU4Z9GADNBbrIaCokmY4SWL1rlLDQgd/V5vktGafqtDyDB7vGR9278
	3aL2Z1R4R/0Tq1OLfoukf1OtAc5B+EBDhvnKKmcLqTQRb30b2PRkFDVtlYajjjU9RQTK7TluMw6
	bpCqbN00LnPqMCBGriv3p1OXJ3CiasRDMxaNCR8GA5gvDsNhau6SS30o3KDGLwpQ=
X-Gm-Gg: AZFdTZcLlsxEEwGfRLBKRl0v2iJ1y2TS9H7qOuQsDhkdzjtKColkhyrTDDaBzPL8NeY
	ZpfqaHg3nuajRkeVzsyQLS7yuPtWZ88HHy0Yse5avuuWIgCdmVn2D+nxrtnsNDGN2sfcjs8cOLP
	OADgfs7N52Es91XzpGyf4lE9uFwDO7UqDqhn4yxnQjyLlxJknH2MChVkrYkeLlrfxGameoF4qNG
	lS2VGexkLLVR+3WNUBRMfe2sByuDW9FxCZ4vRaKVQ5HcPmb4K5jtqEECiuTf7FAxRCDQAwaBbZ/
	HoJiqJo08K+PYuqWJ9rLaWAOBMTZL/WKX1kPv8BcTQLuGf4oZb2C5egMesthxto2JjZnqvnaHAB
	D2Tvdoiro0plNkiK2ng99lz3pB8BYNpVkwoAE4/a7TWfUkB02iXzqfJYlqZexRSJAiinyYf3Pfk
	vbIJfBC4ASgAM937WzEdnS58PjNZ72hCwl5PNsy9j0ru2M4bnSVIr6EZQhFD7gSBZMKD1lBVH/D
	bWPMWwwg91C
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515663185a.12.1796651279846;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515658685a.12.1796651279265;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm926460385a.20.2026.12.07.05.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Mon,  7 Dec 2026 13:47:52 +0000
Message-Id: <20261207134752.1539059-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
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

The wanted-only update is prepared under i_ceph_lock but sent after the
lock is dropped. A reopen can send new write wants and respond to a revoke
before the older close update is queued. If the issue sequence has not
changed, the MDS can then replace the new wants with the old reduction,
so a write can wait for caps until a later update or the renewal retry.
Please ensure an older update cannot override newer demand, including
across revoke responses.

Also, if allocating the close update fails, __prep_cap() has already
changed mds_wanted. The requeued check can then skip the update, leaving
the reader's old wants on the MDS and the other writer without buffered
caps. Please keep the update retryable after allocation failure without
losing newer wanted caps or prematurely acknowledging a revoke.
