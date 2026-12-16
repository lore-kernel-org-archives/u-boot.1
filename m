Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C79B606A334
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rrAwBKaY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms2W7o8u
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 128CE60ED9;
	Wed, 16 Dec 2026 13:46:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z2BnRAg1Jm0j; Wed, 16 Dec 2026 13:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 054716087E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428773;
	b=GUji+TamCADqt6M5PYt5+IXnr/+nx6MDhp+W15dCJWzOogBgOS4CfxVYx4VMn6DuPFfL
	 v1kPrUw4oaxy/h3n+Y9d0X2qmqYJBdVT/qJ6xmwAfdSlXncxcFpGXPNidInLldeDwwyZo
	 fRJ6J6Xam56HYf3XK1rfgE8fVXe7YTKesFujv6aQ72zWoRopWLCZ2DmkRoQZVv3bse3P1
	 hAW29ftZqDFuB/+8hqkKpC7bdPgOr2aqImyrGcDNp5jPFnFkLRb4lOjKKzJWR0/5p07F5
	 unG+13sV7NAfqItk3uUp1OL0KuPgMyg6DUWwp/crJDSfisWf6fh3uYtxmlgbC7qMpmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428773;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j0r3xo9HjaHsWSXjRCjLedadlBUniai8wLwF6Zaeb5A=;
	b=jyxUJ5auaDRyRYBNYCc3xFPwGHU0oyonatzn13lakbbrKweN1LIg5tgKjoymd6ksXlud
	 9UGYHLdTFyrFWAiF3ph2p3NLz6XWnSLNSGoc18FKv/gVujyOqSfigemSONT/sltMdaNlD
	 iD7eRHlGNZDDxhPeF0UFQYkFiGVfuTDV+AJwU08Dr44U8ylF0K3svpgwB91cs5nQVcXCE
	 yoRBqy37TfYpoyd12Jn53qEWhpnK+6AJOa/wsMB0FQU2Sa45nJnSr4KDI9qMwMhOSJbDn
	 QQsV8Qz/7ZaJyyrrthCfcxjwHhHRT3jK4d9xFPcrVgdlGtM6ama0oZCvT6uugfi8kqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428773;
	bh=j0r3xo9HjaHsWSXjRCjLedadlBUniai8wLwF6Zaeb5A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rrAwBKaY/SiJZopSYEv+SBf79pBL9SEniaLej6w5Zhq8p/sD+y7B8PLBUpeU05kbb
	 6vnyKctatJYURYrjGcyjotQpKv3ifnej94RC7aLMRRt1twingS8W+9TT7y/14RvyS8
	 opKE50mFreku0PIFWiH2tobD05JktRCQPYm6rL76WCDo/reJb0iG2PodsDNkypG4eY
	 x5i1up0lRo3uYySHyZC694r9V3ZrGAdwzkfR8NyBPI5HC8WJN3ENCzNmNVEg8SQVm7
	 7F0Dk8MaUfiXFb3/mkYxHLJ1sVwnqTC04Pw2GEgZla9+Cc5aE/IFU6FI1eaHaoKoeh
	 Tgq6l798SeeBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 054716087E;
	Wed, 16 Dec 2026 13:46:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B7A05372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9A6E82254
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZMHDX03SwEE0 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:46:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06A97821F5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ms2W7o8u
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 06A97821F5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3E96945712;
 Wed, 16 Dec 2026 13:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD431F01566;
 Wed, 16 Dec 2026 13:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428768;
 bh=j0r3xo9HjaHsWSXjRCjLedadlBUniai8wLwF6Zaeb5A=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Ms2W7o8ujaAxSPU4uP+hoYdAFv3CKacjpr0Acs7Ckm1rBUrOLsQP9iCb2jd/jSv5r
 xvf+PnWpgztIr8ipChBrCnzvQD13vO1fuYs15Xp30DgS9yQxZPkBaOlC32+7qNnRgP
 f2YLLQJm+dCpDP5gjDbqu2+oHlHymySNIuXo4Wl8IiERauBsoyMHJ6EiLI2Uq1cQHy
 /HvNf3BmQeEPIMcAbAvcY61ffwgTZ4vrtO7TKYc5SI3rfi3nJHkoDs1POOYgHYFSYW
 J2dWiRB1E4C55YTZLA7NybORYl3Cq4TMm3xj3Mweu4fI7TgSpBKEhuiye2y0HDXuDL
 0VUEjKopFylwg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] mmc: sdhci: delay the status clear after a
 response without CRC
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>, Sam Day <me@samcday.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez.ortiz@gmail.com>, 
 Dzmitry Sankouski <dsankouski@gmail.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261126-msm-sdhci-wait-send-cmd-v3-1-cf38d2d321b8@oss.qualcomm.com>
References: <20261126-msm-sdhci-wait-send-cmd-v3-0-cf38d2d321b8@oss.qualcomm.com>
 <20261126-msm-sdhci-wait-send-cmd-v3-1-cf38d2d321b8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:15:56 +0530
Message-Id: <179742875625.2855751.7380531882601789493.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2098;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=ifVOrjmofpjweWbVJbwr32hYV7GeRm3HJwNb/hQ2h80=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpknm3OrMPe9wle/o0Reyf5OKWcuWnHea8rPsFfeqj
 Mqb6x3lO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi30wZGW5tMYrfy+Cs6Jit
 l7mlo9MwUnbbqn+Su6ZM4pX3/F98QZOR4Z/ap81OT+3/t+TtsREw4vo2zz/eYeaW2ZG/DrtsXVW
 5khkA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The issue was observer on Qualcomm SDHCI controllers, where the

s/observer/observed/

> first CRC-checked command after an R3 response (CMD1, ACMD41)
> fails at once with a command CRC error:
> 
> - SD: the CMD55 after the first ACMD41 fails, the card is not detected;
> - eMMC: the CMD2 after the last CMD1 fails and only passes on the
>   MMC_QUIRK_RETRY_SEND_CID retry.
> 
> The R3 response leaves a latent CRC error in the controller. It does
> not show in the interrupt status and does not go away with time. It is
> removed only by a status clear issued a few SD clock cycles after the
> command has completed, and the clear in sdhci_send_command() comes
> earlier than that.
> 
> msm_sdhci hides the problem with SDHCI_QUIRK_WAIT_SEND_CMD, which
> delays that clear by 1 ms for every command.
> 
> Wait 16 SD clock periods before the final status clear of a command
> whose response carries no CRC. Only CMD1 and ACMD41 are affected.
> 
> Tested on the Arduino UNO Q (QRB2210, eMMC, identification clock
> 188 kHz), with a status trace in sdhci_send_command() and without
> SDHCI_QUIRK_WAIT_SEND_CMD. First CMD2 of "mmc rescan":
> 
>   Without this patch                                 CMD2 result
>     as is                                            fails   6/6
>     50 us .. 10 ms wait before the CMD2              fails   3/3 each
>     final clear of the CMD1 delayed by 1 .. 8 us     fails   6/6 each
>     final clear of the CMD1 delayed by 12 .. 32 us   passes  6/6 each
> 
>   With this patch (85 us at this clock)
>     as is                                            passes  30/30
>     1 ms wait before the CMD2                        passes  10/10
>     10 ms wait before the CMD2                       passes  10/10
> 
> Reported-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> Tested-by: Stephan Gerhold <stephan.gerhold@linaro.org> # DB410c eMMC/SD
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
