Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846840;
	b=4wZ1IDsg6dNlHbCeSPgCzHE3cgajEtM18ODt1pXTSEj70OjZZHSBURfN1oiPXKZ00f/D
	 454qFK+NCwalFx/Y87gPdFreS2buBnUU3nFPO4PFSWBMjK3MB0+OCXGidVRYqYAdQxEcH
	 oqlS3fqaj7ZaCA5yPKnCpRo7Y2lx6qZSG7etU5kQqhLU2BGrK3Ak1qlLEAmDe0HqD/Ai8
	 zG2yX2QuYaBTJtMKDBIcEndbbWoYeNjivLFTi7f54To0Psmt/SrrGOmGbLjZ+/jsLlMgs
	 0fXW0DzyqD9DfduggEIuYOiMXIx/AJV0It1Yta3B5p34GfO99zvqTb077jm7uez4g5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c7JqVmuj1RfAQNqwncPZFYe1+zcLNz90YWZKdVqMuHE=;
	b=2+A6FgUiI7f5ENRsWg9wNYhohzthNKpZTA8vcQprktZ5woeWs/NHe1cKZchoBt2OYoNc
	 QG1ChEM9/rGMR4r4DVDkfsY+4ObWpU0Ds4Swt3oZgzbscbITzZRkMpJYhZfyQ039wjUKe
	 98fe7exqx4NsFG0mRPsefrPOqScusFNnXDrfSJKkeWqGOcfQamIECe+EdLLtnnlguiwfb
	 1yAbsGJ+024Gfkr6fNOyANi6r7BmiIjh+Ysp/426EqDT2ifLgjISDmj6DtSxg7TXtArTx
	 AR933KmioDVkH6dpGx9U/9Urm2zIdht96xLEZKgMlqMx+JUL156WekEs6+bAXOGWl5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaLWmPjE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB338606A69D;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaLWmPjE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798846840;
	b=YiwQIqu8nh1ZbONrCWfczehmlwnQS+IVIgiLEe4KQAWlvK6iW0GUJWWEgKjr9wCnkzYb
	 nxBELW8lyLbdh0qxkwdnpqdhQ4M7aXRT56tXt5W0rYWsPeAo9bgku4tFigkeDTG5FKKYl
	 idKs5k/QlT3mVUg9Fq4qq3db8Ivv2+PirFHNKe4OwAc24DCxGYjigD9T1jCX/K9Hy/iUC
	 mnbe0CPCxCSHCeNSxF2DMoipgkJ+yqMr3xVH9KSpgmdaKLTTmn9jgiDXCiExWXZL0sBxY
	 u965VZjQRwoYgohGjwaNanmJrufJVL5n+Pp6h46gTIXTLRwY+XyH5/mJNU2jJVIS8pQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c7JqVmuj1RfAQNqwncPZFYe1+zcLNz90YWZKdVqMuHE=;
	b=DnFsP+rlTdakXwujXRGSRlGJF15EUHIS8S9RUDRVUdvLRbgZ+vYfrdFuFrXEosrQJADi
	 /dAk+P/wvXXuY7ByhVVwSzDN0dsRbDEIq6/f/dcXM3sIGS/LtvmGy6u95D7y0cNEGWQlV
	 VbpUhTZtR6igYZhDvvRtbAxpucQeBwSAt3+9UkuB0re5/wI4UqWeUdUL02A1e6ZBlH6JG
	 s/lklJi+WwOkSjDRYomjIygQOcp4yNz2of1pZpiTA0OKglkSvJsMWwAUNPck5JwFsRKdF
	 mTV+0THJA1p++UoUX2HSlQKgC9eW+0qnQc1DHiZsyqbmvp0+RbZ27Eb9SHtaxnaDvEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A6C41F000C4;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846840;
	bh=c7JqVmuj1RfAQNqwncPZFYe1+zcLNz90YWZKdVqMuHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NaLWmPjEBNdbYx0O/n6oPxYN+U5WgMuHKzb3fhQyQV0NHPD04itd2TBdsR8ETYqil
	 HlZa0NSVyxqrUSoCxwFxipstWV0EV5Fmy3zBbUoq25fVZwgZoND6i1Jk5fmDUOP+sL
	 Yc3vcvLdYEeb0ghjOTZphxu89+mDRLN3UAt71ycmMvymUpCTh+3hf48toCXpWxoCDg
	 91sStNzxyCQr4Pmtf4leHJ1Jq3gcQzTlOJWDK15vym5b11gkkV9Jt/um3f3Cfd8+4h
	 0iIt1qSXQ4hr4YQZTVnEnmh0YiTgNTnfHM9Ch2q4zYO9Kn+uK/umRO+0ThQLdfxILG
	 aA7AQA41Z0mEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89D5E5938B;
	Fri,  1 Jan 2027 23:40:39 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 23:40:28 +0000
Subject: [PATCH 4/6] libceph: find CRUSH MSR rules for replicated and
 erasure pools
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-libceph-crush-msr-v1-4-6ac953081b7b@uk.ibm.com>
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798846836; l=1786;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=THQrDqk6hQOmp5u8DRqZXivqXOs7IGz7G24YULZv0kQ=;
 b=VNqKL3SwDDt4A1GZ67N5FKJ13LdyIteJrRfP/fysdOiSnBvTGmj7N8XIOt/MYdtQ+LRpjlqpF
 4XKcsZOpuwuBN8eRUhLfXJfdbD9dNAxKddVKahZesWq1n+Vwr9u+YAh
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

crush_find_rule() wants the rule type to equal the pool type, but a
replicated pool may use an MSR_FIRSTN rule and an erasure coded pool
an MSR_INDEP one (CrushWrapper::rule_valid_for_pool_type()).  The PGs
of such a pool map to no OSDs, with "no crush rule" logged.

Accept those pairs too.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/crush/mapper.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/ceph/crush/mapper.c b/net/ceph/crush/mapper.c
index 6a1f5c9615b1..bffe0859b2af 100644
--- a/net/ceph/crush/mapper.c
+++ b/net/ceph/crush/mapper.c
@@ -32,6 +32,21 @@
  * Implement the core CRUSH mapping algorithm.
  */
 
+/*
+ * MSR_FIRSTN rules serve replicated pools and MSR_INDEP rules erasure
+ * coded ones, as CrushWrapper::rule_valid_for_pool_type() allows.
+ */
+static int rule_type_matches(int rule_type, int type)
+{
+	if (rule_type == type)
+		return 1;
+	if (type == CRUSH_RULE_TYPE_REPLICATED)
+		return rule_type == CRUSH_RULE_TYPE_MSR_FIRSTN;
+	if (type == CRUSH_RULE_TYPE_ERASURE)
+		return rule_type == CRUSH_RULE_TYPE_MSR_INDEP;
+	return 0;
+}
+
 /**
  * crush_find_rule - find a crush_rule id for a given ruleset, type, and size.
  * @map: the crush_map
@@ -46,7 +61,7 @@ int crush_find_rule(const struct crush_map *map, int ruleset, int type, int size
 	for (i = 0; i < map->max_rules; i++) {
 		if (map->rules[i] &&
 		    map->rules[i]->mask.ruleset == ruleset &&
-		    map->rules[i]->mask.type == type &&
+		    rule_type_matches(map->rules[i]->mask.type, type) &&
 		    map->rules[i]->mask.min_size <= size &&
 		    map->rules[i]->mask.max_size >= size)
 			return i;

-- 
Git-155)


