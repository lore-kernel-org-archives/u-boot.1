Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41615606A32E
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dJ0qyAIw;
	dkim=pass (1024-bit key, unprotected) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=bef3q4nz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6DFB40FD4;
	Wed, 16 Dec 2026 15:11:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TdMwuVeGLhXX; Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E51140FC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433861;
	b=CLlSFSdOnTGa5xYcmyN/wYTsS0kV2SZq+Od5wfzDujkrTM2TnzgRZS0IHJCSBm/m/Dem
	 Ev0aIP+zQrNR0xP/VnK7+cF5eweJMyLjBuTDvVYNlkXHDwg94l9/tHxxFVP4fxJKJxnUS
	 0ybqA+WjmamrfLURE8/WH1rv65Ialx0CCuWd7mUqB7Yk7GQv/N90aEakyiDZRj4zObMzo
	 +CSDo8d3rbK0WvRjnIh+dj2oHFrqZMZ7ksjUpKQ5hK1VlEt90NDVFP4sC5uXeGeTRVm3c
	 shfyUKkwyBH1tNkJwXVCt3hKOenx4rvRvRLZwfk8AdAyOhByDJTZDxkmXj+7iCFpcag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spamd-Bar:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gQwCHrJb5VtEjRViAiStDZNjZ4Qr1ThWYoWrdAmJRk8=;
	b=U8kT7HYK52nT8Z1iBFgCjR2eZ87+SNAHmeYJsAWqYY4IuYfr+OiBFHg0VJXivlNsKmHL
	 4koJw9IXbjbkjH+BYuxdmdOLZSlxOOX84q5gYFT3AELdY8foz2stFTL7evcMqrLy+tt9j
	 LcqLG7k8QNKXtv4TAJvluQ1z5PsW8LBlLJ3y3XoohRKM9eCGppOD6sxpfgkIgcnaw4WQv
	 ffxTORHtq+brNxjGxahsXub7gg0S/7innjISKVf/klkaC+ZpUSI6NthdWxoUltjjaYysS
	 WFg11g6yVXXvDctmlPdDhhkJ50PErEZOZopOY2RUB/LBKPsoqUldH/Xurbxxt6Mpc1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433861;
	bh=gQwCHrJb5VtEjRViAiStDZNjZ4Qr1ThWYoWrdAmJRk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dJ0qyAIw81n93NQNz1bURfcFy0gFa9npQ7p16SL5I7fSmOAZfgXGgmczEEYXGhaeI
	 YqvSf7kIophfFdt9WNy0nObHUAdSqB9Hw2bY4nKHUAXwGHUO+ckYZ29484razQmH6o
	 akghD8ndwNeG04LWy6xEvamL2l5sNVQOuiQL134EBcmFxNefZrumwB4Bpp3HKbojRb
	 pweGV/vaVKY1O58R/8LbIclp8pT5WJxmPCM08ZW3OtMOC2QaN9uLMQ5AvGkS1q07yd
	 HHhYpB65MM0mgR0gl/tj0k/vg3b9aVi/bJiBLzUvou8YVySVTEFk4zD5DLBE25NKPf
	 ulnRKVKBg8zJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E51140FC0;
	Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 936D81A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:10:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 78D6581157
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z0oUjDl5qva0 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57FCC8111F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=217.31.204.67
X-Greylist: delayed 580 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 16 Dec 2026 15:10:58 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nic.cz
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256
 header.s=default header.b=bef3q4nz
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.31.204.67;
 helo=mail.nic.cz; envelope-from=marek.mojik@nic.cz; receiver=<UNKNOWN> 
Received: from mail.nic.cz (mail.nic.cz [217.31.204.67])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 57FCC8111F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:10:56 +0000 (UTC)
Received: from marcharch.office.nic.cz (unknown
 [IPv6:2001:1488:fffe:8:8f8a:daa8:a10e:7064])
 by mail.nic.cz (Postfix) with ESMTPSA id 5CF7D1C0393;
 Wed, 16 Dec 2026 16:01:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nic.cz; s=default;
 t=1797433272;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gQwCHrJb5VtEjRViAiStDZNjZ4Qr1ThWYoWrdAmJRk8=;
 b=bef3q4nzyjn5CxJmaayigfC74QaLnP/0pmtuEfPoEzs1K7IIiSsxBJp0Ho1cH9I0iQkbpr
 m+dQWW7ttDk/1HdCRPdG8Jh9tv78DsooHTanrbhAs4GE7tZwaqJS0MCZfRNVc8I6MsTItR
 A210dH9lcPSFNZTP+u/3UsOaVkQGWnc=
Authentication-Results: mail.nic.cz;
 auth=pass smtp.auth=marek.mojik@nic.cz smtp.mailfrom=marek.mojik@nic.cz
From: =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Marek =?utf-8?q?Beh=C3=BAn?= <kabel@kernel.org>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Christophe Leroy <chleroy@kernel.org>, Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Bradley Morgan <bradley.morgan@linux.dev>
Subject: Re: [PATCH v4 00/13] powerpc: Enable LTO on mpc85xx
Date: Wed, 16 Dec 2026 16:01:10 +0100
Message-ID: <20261216150111.260992-1-marek.mojik@nic.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-0.61 / 16.00];
 INTERNAL_NETWORKS(-3.00)[2001:1488:fffe:8:8f8a:daa8:a10e:7064];
 SUSPICIOUS_RECIPS(1.50)[]; MID_CONTAINS_FROM(1.00)[];
 MIME_GOOD(-0.10)[text/plain]; BAYES_HAM(-0.01)[46.58%];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 FREEMAIL_TO(0.00)[gmail.com]; RCVD_COUNT_ZERO(0.00)[0];
 DKIM_SIGNED(0.00)[nic.cz:s=default];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCPT_COUNT_TWELVE(0.00)[18];
 FROM_HAS_DN(0.00)[]; ALIAS_RESOLVED(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 LOCAL_OUTBOUND(0.00)[]; TO_DN_SOME(0.00)[]
X-Rspamd-Server: mail
X-Rspamd-Action: no action
X-Spamd-Bar: /
X-Rspamd-Queue-Id: 5CF7D1C0393
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, Josef Schlehofer wrote:

> This series allows LTO on mpc85xx and enables it for the CZ.NIC
> Turris 1.x. The Turris NOR image is limited to 768 KiB. LTO, together
> with dropping NVMe and SCSI from the NOR build, makes room for the ubi
> command and the BCH ECC code required by the NAND.

Tested on a Turris 1.1, built with kernel.org GCC 14.2:

- turris_1x_sdcard: the SPL loads the LTO U-Boot from the SD card, NAND
  probes without BUG(), UBI attaches, files load from btrfs, and Linux
  boots from UBIFS on the NAND.
- turris_1x_nor: the LTO U-Boot boots from NOR, NAND probes without
  BUG(), UBI attaches, files load from btrfs, and Turris OS boots from
  the SD card.
- After "env default -a", Linux gets the OTP MAC addresses and serial
  number in both builds.

Tested-by: Marek Mojík <marek.mojik@nic.cz> # Turris 1.1, NOR and SD card
