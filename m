Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB8D606A332
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZR/Pvih1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2935B85ECC;
	Thu,  3 Dec 2026 10:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rxdNxDClhrIa; Thu,  3 Dec 2026 10:19:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8395A85EAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796293145;
	b=QO/34kDA15h1sSpFOnawghvjj3BgKs7ujrcgUkWEKZfb5+xvJlo4n6rNKrVo3LXJsegq
	 8qDFhP9QKFvpCmyL/V1FVu8Yjju1XerMpTw1sKOVR8jWVu42Oa7snX4TYPNBKAAHozGu0
	 QE/zpBYDI05gOR/UsL4iUaWQDqcgy9CBjnoguTdB9l9WHkRYh0Et3dTAc0nSP9Omx+uPk
	 be+w+yKUG9UaBEp0wn29cUi5bmaiNbqmhH4Swibh9PE+1FtZapTrt48qsL/+AQKIzmQdB
	 9IzG+d9pAFonQjVdjJW9Vbwp07t2Fnv30Nfm5vySA7C+hWYE1ObMzqeyJ/y8im8H6Og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293145;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cE6yApthvL6LQm4kaAcckMzvR+N9xZ/g646DLGCNgSc=;
	b=MyVEBuVpEzds28Pm26rdv90EI0pVp8cHlBhuZbj5GKTyXWnyXhoB3822frnKCZXzWAua
	 pIxEyyEk+Dh1CbijoPjoHH5N7zI4G6Gla4F3P4OzkXZIXZYIjg0WI4YFq6i7pzuQhztNT
	 Pgwb+lstXAm3I0BMB4klMKGnm3YSSvEtTOsJwXLV/9FMY2PuyO+FaTk4TO34vSfF4a0UI
	 k4M7BcRH9TWy5DFmT6Umjzra6bG6Lxghlq+KR2oDKOwHndTmXzEItw7JasxUu2sTq0yDM
	 oDw5HWBtiQTSm4rws/PmL+Ftpkd1hTa/+3NW6Dw43DdEBYi5olEmEUW6U/cz/9Zz1ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=andestech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796293145;
	bh=cE6yApthvL6LQm4kaAcckMzvR+N9xZ/g646DLGCNgSc=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZR/Pvih1y99CGKw6WQI9d0TZDm5A1yEBz1Bol+j68hIM9ievS7W0PYvTRGSRWRzpY
	 NZyKylk/GBW8uCxlj7RnA81CqxVc5+FPYHI6A2Oht45Cwett/GwAlkR6N7GyVV0Cgi
	 Q0A5ZvyoaANlXy59rDeNMST0a6J+ScntIYkLwibw53z8TTpSfaURMuVD0zDd/ufu40
	 sNKknOSyx0FMYDU+YWRy3PMA/jhDLiDLOrN3gEe8OumLN81Thfg+qFYtXK6PQMpoWw
	 tiKgj4z6AaiD8FbY5ntrrYKq1MqdaChGSCVW1mReGUOrch5Mk8R7HvooFTwioofbze
	 NE21lWDkKH8/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8395A85EAC;
	Thu,  3 Dec 2026 10:19:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E8329109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D9FFC85E57
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCvWxlMzb-Sz for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5921B85DE2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5921B85DE2
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:19:00 +0000 (UTC)
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
 by Atcsqr.andestech.com with ESMTPS id 6B3AIfVg078676
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 18:18:41 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 3 Dec
 2026 18:18:41 +0800
From: Randolph Lin <randolph@andestech.com>
To: <u-boot@lists.u-boot-project.org>
CC: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini
 <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, Leo Liang
 <leo.liang@sifive.com>, Peng Fan <peng.fan@nxp.com>, Victor Cheng-Yen Yang
 <cyyang772@andestech.com>, Randolph Lin <randolph.sklin@gmail.com>
Subject: [PATCH 0/4] net: ftmac100: fix TX and RX descriptor handling
Date: Thu, 3 Dec 2026 18:18:24 +0800
Message-ID: <20261203101828.1770357-1-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6B3AIfVg078676
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four bugs in the ftmac100 driver, which the Andes
AE350 boards use.

Patch 1: send() returned -ETIMEDOUT when the frame was sent and 0 when
it was not.

Patch 2: the driver used a TX ring of one descriptor. The MAC reads the
next descriptor before it writes back the status of the current frame,
so every frame went out twice. Use a ring of two descriptors.

Patch 3: a received frame with an error bit was never given back to the
MAC, so RX stopped until the next network command reset the MAC. Give
such a descriptor back at once.

Patch 4: an RX buffer was given back to the MAC with no barrier after
the CPU read it, or wrote to it for an ARP or ping reply. The RISC-V
memory model allows the owner bit to become visible first, but this
has not been seen on hardware.

Patches 1-3 were tested on the AE350 platform with the Andes downstream
tree: ping and a 20 MiB TFTP transfer work. On mainline all four
patches are build-tested with ae350_rv64_defconfig.

Randolph Lin (1):
  net: ftmac100: finish with an RX buffer before giving it back

Victor Cheng-Yen Yang (3):
  net: ftmac100: return 0 from send() on success
  net: ftmac100: stop sending each TX frame twice
  net: ftmac100: give back RX descriptors that have errors

 drivers/net/ftmac100.c | 43 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 8 deletions(-)

-- 
2.34.1

