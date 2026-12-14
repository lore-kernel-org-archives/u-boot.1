Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CF2606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 07:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ANmQAVyq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 209DB80D8C;
	Mon, 14 Dec 2026 07:43:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JVLdihEP33pv; Mon, 14 Dec 2026 07:43:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 001C880CEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797234214;
	b=aiz4NxrhUlj+nelKR20guD1vPeeiCUmDZVCSAqNeqJEbcuyI8aCeVNA5TihWl044Yhh/
	 kKyxAqoUdv2BHrUANHIk7oa+1dgoPRfoz5xW7012H8Q1BeT8lB1S2Noz0Qw+dWKdg3e+t
	 lf5C+jxtS13+gekiIwpxB1bfyIN6u54F7jGl/vfqjUnzRbcpSOL3km3nKJwjWARBrSMzu
	 v1nV5qO9+MBZmcMsAwuiMWychWSQrgN1gN/MmNOiCMYJFmq+Qi0foiIQZJ3tznj4JXUb4
	 ht30954zD7fY6HSvEQ5tGvR7DPzc4f2GZSuDM+jHf77OqRdNwvdXHXiTORXVq8ETc2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797234214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Fyy8NAq+tWfenCyt0ZkGiPZHJUrzkR+HF+IgZZJadQ8=;
	b=SHdADjn3bmP23d/KlWB3UlCxdPC/RJyDMzDDiRIBFRz1iQZ2ikBIII2MI+Z3UdFDevcl
	 rYq2mCULS60EG4WbFoft174pWRXCkcFVqcNDvMX7tUDZqXGgqnKzHk8BoXPjel3+zfVmr
	 vt3e9TnMiRA3T8uey/fGZVZbHBOD635uwVlNCxxE4xUtaG1j1MlIxGIyivjnYF1AQxw5h
	 uE2iEjb5GgzeDLUqfhwPz2NAKam6EmvOUTjOKymIiuftivbBjFMN0w46jd0iv36YkgAvk
	 ztpqzu1wbuwA2teRVFRYqrMPCmVvWRplbuQrP7sHDJhPz+tHs6v0Hg7/Ho3/wWHEvuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797234214;
	bh=Fyy8NAq+tWfenCyt0ZkGiPZHJUrzkR+HF+IgZZJadQ8=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ANmQAVyqBmaZN8ONYSo0ufCgOLIU2ZlJ72fyta5RBBAXcqLdX8AZNsyBf97ASsaL2
	 66HBisDCmX2bCDgUnMW+4rFG79H5g8cc/AFAHwrc7UemkyEh8S7zd0oQrDsVLDIay8
	 Er+B+b280HDmSoSpvORPFvrT12LRZfSUrgZ1Dp8LSh9aFvIPDhQnyWSbD8PrfbmFfL
	 5jeSM/i864sxLJ9Uk5zz6/6pb7KrMYtEybu3FrpjnMLfTDcBAFsBWDc3xndsoTbVmB
	 T9z/++/p5cM8zwK9SKuipWzX+0YEMXcuUsltEbIsp0yP3cxsat0d+k5NlpeprflmkR
	 o4Dv0JXSHvupw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 001C880CEE;
	Mon, 14 Dec 2026 07:43:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ED80372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40389400A1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qxNsKHd0UnEJ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 07:43:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6490640079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6490640079
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:43:25 +0000 (UTC)
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
 by Atcsqr.andestech.com with ESMTPS id 6BE7h1Kr013489
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 14 Dec 2026 15:43:01 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 15:43:01 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 15:43:00 +0800
From: Randolph Lin <randolph@andestech.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
CC: Randolph Lin <randolph@andestech.com>, <u-boot@lists.u-boot-project.org>, 
 James Hilliard <james.hilliard1@gmail.com>, Sean Edmond
 <seanedmond@linux.microsoft.com>, Randolph Lin <randolph.sklin@gmail.com>,
 Victor Cheng-Yen Yang <cyyang772@andestech.com>
Subject: [PATCH v2 0/3] net: tftp: fixes for tftpsrv and windowed transfers
Date: Mon, 14 Dec 2026 15:42:50 +0800
Message-ID: <20261214074253.4115628-1-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203092328.1392773-1-randolph@andestech.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BE7h1Kr013489
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are three fixes for the TFTP code of the legacy network stack.

Patch 1 makes the transfer rate that tftpsrv prints correct. tftpsrv
never set the start time of the transfer, so the rate came from a stale
value.

Patch 2 lets tftpsrv answer a repeated write request. tftpsrv took a
new port when the first request arrived and then dropped the repeat that
a client sends to port 69 when it did not get the first answer, so the
transfer failed. Only a write request from the same client is accepted
on port 69, so a request from another client still cannot take over the
transfer, and no other packet type gets past the port check.

Patch 3 fixes the check that tells an old block from a new one in a
transfer with a window (RFC 7440). The check took every block number
from 32768 to 65535 for an old one, so a block lost in that range was
found only by a timeout. This affects tftpboot with tftpwindowsize.
tftpsrv sends one ACK for each block, so it is not affected.

Each patch has a Fixes: tag, so they can go into the current release.
The lwIP network stack does not need these fixes: its tftpsrv keeps
port 69 for the whole transfer, sets the start time when the request
arrives, and its receive path has no such check of block numbers.

v1 passed the existing TFTP unit tests on sandbox64 (ut dm
tftp_download_only). v2 changes only patch 2, and the code builds with
and without CONFIG_CMD_TFTPSRV and CONFIG_TFTP_TSIZE.

Changes in v2:
- Patch 2: accept only a write request on port 69 (Jerome)

v1: https://patchwork.ozlabs.org/project/uboot/list/?series=537832

Victor Cheng-Yen Yang (3):
  net: tftp: start the transfer timer of tftpsrv
  net: tftp: answer a repeated write request in tftpsrv
  net: tftp: fix the gap check for block numbers above 32767

 net/tftp.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)


base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad
-- 
2.34.1

