Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907B6606A332
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q7SWInwQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D984A6161E;
	Thu,  3 Dec 2026 09:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LEb4T0MPsl-x; Thu,  3 Dec 2026 09:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7653461623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796289997;
	b=Hfb0v9dicgn5EHq+2YS0+f7MS9/P1OKzoMnfAE60X2HtkoeHPxwiGySEr/ef749wCMf9
	 w9xhtlwhg9YnqijUtkQfxyBpomrhQkWWgwSCA6Ur30Oe8MnPd43zrv4+/JtdwTWTrUK0n
	 4WM5cAT49D1xZbx4wPIFVEOtA+pcB2/yFRyxNDvY2WjulG5/HD3pMmnOrTWvV/1YSGLd+
	 z+DvrrNJIas+o97CSLsckMNIiALMUF0KMoCQdfXc5itaC+9C3lSZiZIrA5nEJNVFrlGzI
	 sj6ZtLEDQhEvjFNS5zmgpuPIRs9d+YLOfEVAeoG4Km/Ti7NWyFsvEQNZOwJz3zxEfTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796289997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:
	 X-SPAM-SOURCE-CHECK:X-MAIL:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SVHS60ipc/PPZLwD6AuevP8hqjRH5avum/yFsdRVvp8=;
	b=pDwlmv5F5UdUVG4Yssab+/MqxNvT/2z7PDu+7XfJgQNUBTHJyTUfFkkREpoOey0mFpY+
	 UH+kOXPqeNlTR9B4fw1/bx8T+Tvs4jOziNxcH4Deg1H8GUHlKvrAJbPpOTtBez3faPeO8
	 jW1NDdakDEfHK8uGnkt8TiDbQs+0175WRBAY53F4kwzNdBMVx1gz8VzlMl3jp9mpq9zpr
	 owKp+OukdJ3QlZMHgJ1qUKMTtCPeI41cOHeN4h3At8hZkbFbkFomR5LPCj3SmcHtMvu30
	 m6XuJUPQHRCrAGsE102xLhwjPGUvOvug5mvX/xtwjqVPYeEXP6JEv317XsD2sqG9YMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796289997;
	bh=SVHS60ipc/PPZLwD6AuevP8hqjRH5avum/yFsdRVvp8=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Q7SWInwQAectRmnanvBuAHgVGlJakUSvMdZjL5gw40BtMoEDsHU6CUYr8BKYKF05/
	 wIOJ3mM6zAbDRFdDWV6+8HFItnD9GbMw9aQqVC9f0Za8z7HfbHVirRQua8m1xWeDT8
	 122iP7EQMqowoU4h3v2vsi2QUXhNcFJSkxGNc7IUhfIeK2R8Z3QDjzjy/VEAI+xVxZ
	 iO5McNRRTE+1VpgSSiQmiykeglD1ONygpNR3CbCYcQ7ebXM9lJ8jl9fyhYl8gUqxrv
	 NzS4WAqlE6h2MCM6QZ9aiXzSWBXjOTysO3xhaViAmq7p2dm7Hokfdj8r+36OYAq21/
	 yVP4wJ269j1Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7653461623;
	Thu,  3 Dec 2026 09:26:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BCA382C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AEA8E403FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJMw6b__iNOK for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 13D38400C7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=220.128.198.184
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.128.198.184;
 helo=atcsqr.andestech.com; envelope-from=randolph@andestech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=andestech.com
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 13D38400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:26:33 +0000 (UTC)
Received: from Atcsqr.andestech.com (localhost [127.0.0.2] (may be forged))
 by Atcsqr.andestech.com with ESMTP id 6B39OJ5k047600
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 17:24:19 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
 by Atcsqr.andestech.com with ESMTPS id 6B39NgdK047310
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 3 Dec 2026 17:23:42 +0800 (+08)
 (envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 3 Dec
 2026 17:23:42 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 3 Dec
 2026 17:23:41 +0800
From: Randolph Lin <randolph@andestech.com>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
CC: <u-boot@lists.u-boot-project.org>, James Hilliard
 <james.hilliard1@gmail.com>, Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, Randolph Lin
 <randolph@andestech.com>
Subject: [PATCH 0/3] net: tftp: fixes for tftpsrv and windowed transfers
Date: Thu, 3 Dec 2026 17:23:25 +0800
Message-ID: <20261203092328.1392773-1-randolph@andestech.com>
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
X-MAIL: Atcsqr.andestech.com 6B39OJ5k047600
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
transfer failed. Only a repeat from the same client is accepted, so a
request from another client to port 69 still cannot take over the
transfer.

Patch 3 fixes the check that tells an old block from a new one in a
transfer with a window (RFC 7440). The check took every block number
from 32768 to 65535 for an old one, so a block lost in that range was
found only by a timeout. This affects tftpboot with tftpwindowsize.
tftpsrv sends one ACK for each block, so it is not affected.

Each patch has a Fixes: tag, so they can go into the current release.
The lwIP network stack does not need these fixes: its tftpsrv keeps
port 69 for the whole transfer, sets the start time when the request
arrives, and its receive path has no such check of block numbers.

The existing TFTP unit tests pass on sandbox64 (ut dm tftp_download_only),
and the code builds with and without CONFIG_CMD_TFTPSRV and
CONFIG_TFTP_TSIZE.

Victor Cheng-Yen Yang (3):
  net: tftp: start the transfer timer of tftpsrv
  net: tftp: answer a repeated write request in tftpsrv
  net: tftp: fix the gap check for block numbers above 32767

 net/tftp.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)


base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad
-- 
2.34.1

