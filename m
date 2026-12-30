Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593696;
	b=f9skFUrzTd4w6Kfwts1vecPiIrtxjaV64g7qUxaEwrvBZ7zm/+0nYt5tHIq5cSaLWp2m
	 9u2V+Pnjxlpu1ZV216GC6gM6vBYhUt2WjJN5SVBtiCSDqGwGJ3iaRUIP2eNMNfCIZ73qf
	 dUcC8GGV57daTbtc1K+2bG3iNJ6PN0XoHfqQdu1naYeYymaxdgHjDWAGFHtBxjsqNjpt+
	 V4D0VGMbvpDJasflsAMgcrUsDe5CoZOevPLbrbfEIJmDBMDIInnJdThRDsrLC+Y8qccDS
	 RmgiDpfsm3TLEqFlqyfxE8gT4bvEyvuX8c5CAn/RxMVC+hfI89uE5SDaV6VHb9Ezatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593696;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=rEJGLjh1OCr/sj6v9NM/oN33B2LTRR5hQwALcqe12lA=;
	b=jOAbyaSqtrFcU/JKuAGgFsOk694tp44LYaiFOHVdCyu4q4c9Qx9VoaWiDSZWKc1MFoll
	 Qi+Z785Xl4GylGHxzYOi1hKWUVhkhr53biB3lgafLyh67UFzbffd6gdTDYuJWEl4/BJAq
	 gYWD8e1CfHXopNPEGZtxdMtGix1OnLFMof2MwuwiOSFOWG+3DQ9FtoDqaoZhwPYdPAA16
	 vYbp2f9KHDBo4m1Jh8GsGXa7BgJzTKc25c4d+Tevyo9raBXAYxwQOmEYR4gDjxvz9lCtO
	 DTNkicQAYYULmhFLhKz6RQOG0i62QSiZa4S82H/SC3KzkNPTBP4iP1yDeFUMnepqJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTbiEt9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B653606A690;
	Wed, 30 Dec 2026 01:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTbiEt9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476B21F000E8;
	Wed, 30 Dec 2026 01:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593696;
	bh=rEJGLjh1OCr/sj6v9NM/oN33B2LTRR5hQwALcqe12lA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=bTbiEt9QjcCzEgQwez52JhDcqrXwaywz7TiFJMy8RmFvj9sjl+ekbVyO0KlHZ56C1
	 9daIYJ8APmwVR2/ttL+/xeh+Txmj2SkTuru/NefORCUlVpHICc4ghExN4YDdRWimap
	 g4zd2fHj+9dsJNCVOBXejq07K1jjnemF8AGlk77BaWaxSPvhOclq8zPZsbFqXZPraz
	 9fPgRvLNKJd6ThZg+fQtU0By7mNjVtMatN65jQkalrdjzyzF8Or+pgndaLpT8P4B3g
	 aCQj0bum8Ygt3v73OnbdWjXBdZciXRZm/Pg6l4TNyyFDBhe8+NarIfrE8FsJmibr06
	 WdnkcZ3NN2FRw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D67A380820F;
	Wed, 30 Dec 2026 01:21:36 +0000 (UTC)
Subject: Re: [GIT PULL] Ceph updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261229183305.3129770-1-idryomov@gmail.com>
References: <20261229183305.3129770-1-idryomov@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261229183305.3129770-1-idryomov@gmail.com>
X-PR-Tracked-Remote: https://github.com/ceph/ceph-client.git tags/ceph-for-7.5-rc1
X-PR-Tracked-Commit-Id: 1dfc5a077331b269f0299a129da5cf0ad3b09793
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 86882400f06c78d6b0d771eb448004badd9c4b87
Message-Id: <179859369471.3146953.5968529430224061774.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:34 +0000
To: Ilya Dryomov <idryomov@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 29 Dec 2026 19:32:48 +0100:

> https://github.com/ceph/ceph-client.git tags/ceph-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/86882400f06c78d6b0d771eb448004badd9c4b87

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
