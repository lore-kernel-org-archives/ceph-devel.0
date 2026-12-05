Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796468164;
	b=IJkvCLkRABHG1pl3oK17SI/924jburtopGds6mp00rSLpJLm5CU3fW4cSt/nOp1ykcuc
	 +SzP1CfMJfpAM0YlXVlmYReHY55J9vBDnBa3tj/NyK6oN1BCAKivkrqq0bgGIkNjDg6WX
	 I7MYtNkMotmyFdFfv4pmYhdZ2KrSJpk1sTat9Uu1AAxCRjNAwmZgrnLarmDDErkOkTubV
	 2tHTgz/4fi1/gi9QWVwLXJcaOjTlVNb23MUcruJcOQ48DdIZ7buNkLqPLlveP41lDa+l2
	 k/rzguwTWMgijRyk0wvhaUSvSIx9GE5BuIStRsRmWucGtoHf4iGfJ0v8+OzDQJqV1PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
	b=MtbHEZB0Rs5LBE5gmiLeu3W1ME83fLNpSsMPAmD8yHFIGFEM8icIcu4p9L/8aZn46Aeq
	 Bjk5yAMfd9j/9XzR90g4slhnTmijCtcCPtFE7zEAOodxTOsuUvhKQpPcSX2FrHhfIOJDU
	 U5Wc9ZJGI91cS5zCaERr6Y5Fk3IpcJS4GyBQmFLSrqnO4OfaA2hzvGV/Kx7AUAunF2prX
	 R8r6wIrqJEXP6TS8Nqjuq+ZMM3g5YWbH7yKk3wyWej482RuqGZCK6s3Hdj9ChAAiewGO4
	 oes61hz9yYW0U6aS1b/HB+9NRMJ7pRJxYRqNCACoZ6C2jk4j/RA3c/6IJCluBrI4ruw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mrBtYoyR;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E990E606A334
	for <ceph-devel@vger.kernel.org>; Sat,  5 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E990E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mrBtYoyR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2185222a12.1
        for <ceph-devel@vger.kernel.org>; Sat, 05 Dec 2026 02:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796468161; cv=none;
        d=google.com; s=arc-20260327;
        b=XP/D9SuPnRuaA1BdDzh2hnR93VrmVoKorUNSsScU55rlPwsRZsBOY7MSbyMChZYRTa
         RWxs+Yl+xtHjRJt5aTzj8JHRNTWctxAQ27b1Hp4k21875/7jQJ/44u6CiISEEUzF4Sf7
         HwMZQJCoq6DnuzknIZ7aHXQZ2HVDqGdbuTvvXIeUzEmI6ITQfWP+xVMvoHuDpujTBBUN
         rWUWco6bQDYJ0jIhHqVueTUAHq4yhQgnSnpgbfNI74oQUpLRhjE42tE0favRUEVp4tCE
         BEPP9pj4xWVzMQPWsOcBNr5YEPdYmpD0adVmLNxy7RjUnifk9yWnCI0VNfUC0S6s5GuA
         K0rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        fh=+QTuLg2/CcKTTpqWzdwfrL9LcMzUkeZR7S+sYBV4Szw=;
        b=an2ipgkxiI8gOXa6zpLe3QBovSejwJ3kgdssA6q77F15SbJqIvxzNnDy/7osReNhSl
         9PETOUJA02yc3k8c7D8G3Ll9yIDQ8nnr3RDOQMEiDF+yUpAvUgHWn+vhTlL1R5/cxJwP
         L6ofbR1GUU0dDCfNv3lfdfDPAA7YVK+Mxyb788C30ZTXdM3gnpy9pl4UaV7E+WR2d+Bz
         h5z84ZUGGUxykArea4dsmc8sOlBvd6UL9X7RPrROGQT2JTW28seYUnm5yPUOj2QI0UCN
         oEApwbV+GwVf3JMWOhZAdambTaWZiUM7gz0zJfVcAWvn0b2y8+zkG4ZYNf9fX9KwgHBy
         8RyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796468161; x=1797072961; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        b=mrBtYoyR7gfCejoWvkhM5F3s5fJKZDeq2J8vyl5sWPRVP5c4WWZ/dVt2qQkAj/d0NE
         oZnza87macWnr8/C3zFnKaKeJJtlNMCOHV3l+EQvlx69dUyCzQm+084bk/X53fZZ5E1b
         BPz2WWqIPPosJ7KJ+ucCV0lF6Pgm69FaghbfM75ZfV59UFvgv3u2UJZKmx9CbfL5x0x0
         REAnUZe7gYmUvWbtA2AROpP27TJ9/GKMt8eHlW9xs8WZmhqKufnekgVdVWRe+7ER/Z30
         DnyzvKgQ9OzXEVNEV0vmOWkLxMlbFFztEaHjDN90dsjfKT6IreTNFyFOQNp74uxK2LmB
         UqoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468161; x=1797072961;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        b=mcE3dmHD0lK09tJWcxUUBFozTUBMRtDEvPrcHVO5og4Ou2ydG4ez7mCWRDFpycE6cs
         mCE75uAAgJ/hNM8D2gwInPC7oqFiO4fGuuCJcUItDOo20xrCqLCjuXwpflNKfoi7X+6r
         1jvdK0Y8N0BBLDGGr/QrLJy6Wn/50Ti7DKWlljhizqBAZhjnaP0kRT/Y2MZR9C6N0iOu
         6/mSqXiTkzgzY58cm08Z01qgyS7QVNWPzAlCNLdbVrUp48lRW099zrAHUsGFPrre6lRg
         8redgarAWihIvrM9LXZ4By5ZCjG1o0joxuMLB/799+gpWyYb0/U+N8vovCWMbE5ahbjg
         qV6Q==
X-Forwarded-Encrypted: i=1; AL+hErH4o1GSqVlKFhlgXnE4eIga0W8hq9rAYYFSxVfLpk1XUlpC7cu4n/GpyBcKLXFL1//ewWQCkJJJbgAR@vger.kernel.org
X-Gm-Message-State: AB4q+uGaRbzm8sx4EAxYPN/u7tJ+y9/BR4yDeAM6hGa71d9FdV4ggzVY
	BVU6F5Uy1HheSILsi3km4AA2+GgoEhZ30BaTptqkDMf/OhmI/IZsVC/9E/cOIm75y1plPZVyJSX
	rp3LfxconPb8UGZPqmJtnzdwC/u7ryj2V+GH2l1aSPw==
X-Gm-Gg: AZFdTZcEsq3z23FNUCi9itJjGHYJHVpnKaSUwStkXKPFFXXT9+CPyY+gYO05aN6MYa/
	yYv1u43Ezojo+eseIITUwHn62egiCoUdzkCdS7m0Vc21D2k1kd709B/tU2rrFPtRugUA2S+e55O
	gimzbXb9LMCWYuugCGoum9v/zc7YzhxFFVSTf7KVOO4x5g9ZmSFNpPtAUTsVxFDhMj/suNq5YNB
	6OBdHDTM5OhhG20fgKqZqagve1x/1OUehvoPVeuLX+E1n+3flgVTivQO1kYOENQpk2713nvs2wc
	hxVnIKBJGc0E9fIRCGzas0ZfNhmX6nRu81vYsR1jM9J753xfoVBFgkVA0nxB2o0gd7Eg9PPFVWK
	xHNcWt1+1PUm4ZWw9ZhH0kqARZ1hoQRHhTpnbagEyR8j6XZk+6Q5kdUbkYvpYNCOTf08UJxA4xT
	WRqoexgKDdwsiaFKfMCuX+O9yC/4I=
X-Received: by 2002:a05:6402:13c8:b0:6b6:f5b0:889a with SMTP id
 4fb4d7f45d1cf-6bcc173c569mr3092124a12.35.1796468160984; Sat, 05 Dec 2026
 02:56:00 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-ceph-mmap-no-overwrite-v1-2-323689b39a29@clyso.com> <20261204215859.a5U1Zloy-lkp@intel.com>
In-Reply-To: <20261204215859.a5U1Zloy-lkp@intel.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 5 Dec 2026 11:55:48 +0100
X-Gm-Features: Aa3M54rzYorqGuxek4n7gLx7ATg8ASxUJCbDyaSSWhM71KnaCILrbOXLxmEDaT8
Message-ID: <CAOJNxRJpn9ZrQU0n3TeNtFh8XaPHj+n2iodWOV1UwYAvvjai=Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ceph: don't let a mapped write overwrite other
 clients' writes
To: kernel test robot <lkp@intel.com>
Cc: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, oe-kbuild-all@lists.linux.dev, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi

Thanks reporting this and will send the V2 to fix it.

BRs
- Xiubo

On Sat, 5 Dec 2026 at 10:56, kernel test robot <lkp@intel.com> wrote:
>
> Hi Xiubo,
>
> kernel test robot noticed the following build warnings:
>
> [auto build test WARNING on 3f90412e989cb381d4bf96260468f5c7b2d08655]
>
> url:    https://github.com/intel-lab-lkp/linux/commits/Xiubo-Li-via-B4-Relay/libceph-add-the-CMPEXT-OSD-op/20261204-012211
> base:   3f90412e989cb381d4bf96260468f5c7b2d08655
> patch link:    https://lore.kernel.org/r/20261204-ceph-mmap-no-overwrite-v1-2-323689b39a29%40clyso.com
> patch subject: [PATCH 2/2] ceph: don't let a mapped write overwrite other clients' writes
> config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204215859.a5U1Zloy-lkp@intel.com/config)
> compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204215859.a5U1Zloy-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261204215859.a5U1Zloy-lkp@intel.com/
>
> All warnings (new ones prefixed by >>):
>
>    fs/ceph/addr.c: In function 'ceph_write_kept':
> >> fs/ceph/addr.c:1517:1: warning: the frame size of 1352 bytes is larger than 1280 bytes [-Wframe-larger-than=]
>     1517 | }
>          | ^
>
>
> vim +1517 fs/ceph/addr.c
>
>   1339
>   1340  /*
>   1341   * Write back the runs @ext[0..@n) of the locked @folios, which
>   1342   * ceph_folio_keep_base() kept a copy of when they got dirty.  See there.
>   1343   * The runs are all in one object.
>   1344   *
>   1345   * Send the folios whole, each run after a compare of the object's bytes
>   1346   * against the copy, in the same request: the OSD writes a request only
>   1347   * if no other client wrote there since.  The requests are all in flight
>   1348   * at once.
>   1349   *
>   1350   * A request that lost its compare goes again with only the bytes this
>   1351   * client changed: the bytes it did not change are left as other clients
>   1352   * wrote them meanwhile.  That is what a merge of the folio with what is
>   1353   * there now would write, in one more round trip, and without a read.
>   1354   * Whole folios go out when nobody else writes, though: writes that do
>   1355   * not cover whole blocks are more work for the OSD.  For a while after a
>   1356   * lost compare, the changed bytes are sent right away.
>   1357   *
>   1358   * A byte this client set to the value it had in the copy, after another
>   1359   * client changed it, is taken as not changed: that store is ordered
>   1360   * before the other client's write.
>   1361   *
>   1362   * Returns 0 or a negative error.
>   1363   */
>   1364  static int ceph_write_kept(struct inode *inode, struct folio **folios,
>   1365                             struct ceph_merge_ext *ext, int n,
>   1366                             struct page **pgbuf,
>   1367                             struct ceph_snap_context *snapc,
>   1368                             struct ceph_writeback_ctl *ceph_wbc)
>   1369  {
>   1370          struct ceph_inode_info *ci = ceph_inode(inode);
>   1371          struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
>   1372          struct ceph_client *cl = fsc->client;
>   1373          struct ceph_osd_client *osdc = &fsc->client->osdc;
>   1374          int nreq = DIV_ROUND_UP(n, CEPH_MERGE_EXTS_PER_REQ);
>   1375          struct ceph_osd_request *reqs[DIV_ROUND_UP(CEPH_MERGE_MAX_EXTS,
>   1376                                                     CEPH_MERGE_EXTS_PER_REQ)];
>   1377          struct page **pages, **bpages;
>   1378          unsigned long conflict = READ_ONCE(ci->i_kept_conflict);
>   1379          int i, q, f, npages = 0, nlost = 0, err = 0, err2;
>   1380
>   1381          for (i = 0; i < n; i++)
>   1382                  for (f = ext[i].first; f < ext[i].first + ext[i].nr; f++)
>   1383                          npages += folio_nr_pages(folios[f]);
>   1384          if (pgbuf && npages <= CEPH_MERGE_MAX_FOLIOS) {
>   1385                  /* no allocation for order-0 folios gathered in a batch */
>   1386                  pages = pgbuf;
>   1387                  bpages = pgbuf + npages;
>   1388          } else {
>   1389                  pgbuf = NULL;
>   1390                  pages = kmalloc_array(npages, sizeof(*pages), GFP_NOFS);
>   1391                  bpages = kmalloc_array(npages, sizeof(*bpages), GFP_NOFS);
>   1392                  if (!pages || !bpages) {
>   1393                          kfree(bpages);
>   1394                          kfree(pages);
>   1395                          return -ENOMEM;
>   1396                  }
>   1397          }
>   1398          npages = 0;
>   1399          for (i = 0; i < n; i++) {
>   1400                  ext[i].pg = npages;
>   1401                  for (f = ext[i].first; f < ext[i].first + ext[i].nr; f++) {
>   1402                          struct folio *base = ceph_folio_base(folios[f]);
>   1403                          int pg;
>   1404
>   1405                          for (pg = 0; pg < folio_nr_pages(folios[f]); pg++) {
>   1406                                  pages[npages] = folio_page(folios[f], pg);
>   1407                                  bpages[npages++] = folio_page(base, pg);
>   1408                          }
>   1409                  }
>   1410          }
>   1411
>   1412          if (!time_in_range(jiffies, conflict,
>   1413                             conflict + CEPH_KEPT_CONFLICT_HOLD)) {
>   1414                  struct ceph_diff_run runs[2 * CEPH_MERGE_MAX_EXTS];
>   1415                  int ext_of[2 * CEPH_MERGE_MAX_EXTS];
>   1416                  int total = ceph_diff_runs(ext, n, folios, runs, ext_of,
>   1417                                             2 * n);
>   1418
>   1419                  if (total <= 2 * n) {
>   1420                          err = total ? ceph_send_diff(inode, pages, ext, runs,
>   1421                                                       ext_of, total, snapc,
>   1422                                                       ceph_wbc) : 0;
>   1423                          goto out;
>   1424                  }
>   1425          }
>   1426          if (time_in_range(jiffies, conflict,
>   1427                            conflict + CEPH_KEPT_CONFLICT_HOLD)) {
>   1428                  err = ceph_write_diff(inode, folios, pages, ext, n, snapc,
>   1429                                        ceph_wbc);
>   1430                  goto out;
>   1431          }
>   1432
>   1433          for (q = 0; q < nreq; q++) {
>   1434                  struct ceph_merge_ext *qe = &ext[q * CEPH_MERGE_EXTS_PER_REQ];
>   1435                  int m = min(n - q * CEPH_MERGE_EXTS_PER_REQ,
>   1436                              CEPH_MERGE_EXTS_PER_REQ);
>   1437                  struct ceph_osd_request *req;
>   1438                  u64 wlen = qe[0].len, tsize;
>   1439                  u32 tseq;
>   1440
>   1441                  req = ceph_osdc_new_request(osdc, &ci->i_layout,
>   1442                                              ceph_vino(inode), qe[0].off, &wlen,
>   1443                                              1, 2 * m, CEPH_OSD_OP_WRITE,
>   1444                                              CEPH_OSD_FLAG_WRITE, snapc,
>   1445                                              ceph_wbc->truncate_seq,
>   1446                                              ceph_wbc->truncate_size, false);
>   1447                  if (IS_ERR(req)) {
>   1448                          reqs[q] = NULL;
>   1449                          err = PTR_ERR(req);
>   1450                          continue;
>   1451                  }
>   1452                  if (WARN_ON_ONCE(wlen != qe[0].len)) {
>   1453                          /* a folio crosses an object boundary */
>   1454                          ceph_osdc_put_request(req);
>   1455                          reqs[q] = NULL;
>   1456                          err = -EIO;
>   1457                          continue;
>   1458                  }
>   1459                  tsize = req->r_ops[1].extent.truncate_size;
>   1460                  tseq = req->r_ops[1].extent.truncate_seq;
>   1461                  for (i = 0; i < m; i++) {
>   1462                          const struct ceph_merge_ext *e = &qe[i];
>   1463
>   1464                          osd_req_op_extent_init(req, 2 * i, CEPH_OSD_OP_CMPEXT,
>   1465                                                 e->objoff, e->len, tsize, tseq);
>   1466                          osd_req_op_extent_osd_data_pages(req, 2 * i,
>   1467                                                           bpages + e->pg, e->len,
>   1468                                                           0, false, false);
>   1469                          if (i)
>   1470                                  osd_req_op_extent_init(req, 2 * i + 1,
>   1471                                                         CEPH_OSD_OP_WRITE,
>   1472                                                         e->objoff, e->len,
>   1473                                                         tsize, tseq);
>   1474                          osd_req_op_extent_osd_data_pages(req, 2 * i + 1,
>   1475                                                           pages + e->pg, e->len,
>   1476                                                           0, false, false);
>   1477                  }
>   1478                  req->r_mtime = inode_get_mtime(inode);
>   1479                  ceph_osdc_start_request(osdc, req);
>   1480                  reqs[q] = req;
>   1481          }
>   1482
>   1483          for (q = 0; q < nreq; q++) {
>   1484                  struct ceph_merge_ext *qe = &ext[q * CEPH_MERGE_EXTS_PER_REQ];
>   1485                  int m = min(n - q * CEPH_MERGE_EXTS_PER_REQ,
>   1486                              CEPH_MERGE_EXTS_PER_REQ);
>   1487                  size_t bytes = 0;
>   1488
>   1489                  if (!reqs[q])
>   1490                          continue;
>   1491                  err2 = ceph_osdc_wait_request(osdc, reqs[q]);
>   1492                  for (i = 0; i < m; i++)
>   1493                          bytes += qe[i].len;
>   1494                  ceph_update_write_metrics(&fsc->mdsc->metric,
>   1495                                            reqs[q]->r_start_latency,
>   1496                                            reqs[q]->r_end_latency, bytes,
>   1497                                            CEPH_CMPEXT_MISMATCH(err2) ? 0 : err2);
>   1498                  ceph_osdc_put_request(reqs[q]);
>   1499                  if (CEPH_CMPEXT_MISMATCH(err2)) {
>   1500                          /* lost the compare: send what this client changed */
>   1501                          nlost++;
>   1502                          WRITE_ONCE(ci->i_kept_conflict, jiffies);
>   1503                          err2 = ceph_write_diff(inode, folios, pages, qe, m,
>   1504                                                 snapc, ceph_wbc);
>   1505                  }
>   1506                  if (!err)
>   1507                          err = err2;
>   1508          }
>   1509          doutc(cl, "%llx.%llx %llu~%zu %d runs of folios, %d requests lost the compare\n",
>   1510                ceph_vinop(inode), ext[0].off, ext[0].len, n, nlost);
>   1511  out:
>   1512          if (!pgbuf) {
>   1513                  kfree(bpages);
>   1514                  kfree(pages);
>   1515          }
>   1516          return err;
> > 1517  }
>   1518
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
