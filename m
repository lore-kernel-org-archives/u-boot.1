Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F633606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 20:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I18XDUCy;
	dkim=pass (2048-bit key, unprotected) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=EfWSkyHn;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=jI4WM51i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98E5B60FCA;
	Thu,  3 Dec 2026 20:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hb5emPstw1nx; Thu,  3 Dec 2026 20:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B45B060ED4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796328546;
	b=KB6rl8O4HlCtHGcI4wF1SkrTozKozMqPFv7tSufxUQgvUy8ypLTYpwWU68zyPSwZeEJh
	 Ijc7UQrNuGPjGe3k8Tv7pozS2rT5J1k+8F9wUqio3pCrNbD/48MY4ndv3b7WHw+6GL1ZY
	 KLoaFKcw2uDL8T9uF0gfAZAc8/Ru9UQCFnZMQsgRtpuSBd6Lxjq+o3iTqvdOJPA2Do1Zk
	 V8BmzLvz2MQbJW6gCJpnY4ZnDg22NJwkM3pz+S8eMtel8J918XP6en2Wnj3G6426G6TG0
	 g0OqcKmh/kGiqBjejyNWJbB51GWh6kNFcJSgyGeTI2ECZG5IUL+FhxhiIFIk/iZFCSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796328546;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:CFBL-Address:
	 X-Forward-Email-ID:X-Forward-Email-Sender:X-Forward-Email-Version:
	 X-Forward-Email-Website:X-Complaints-To:X-Report-Abuse:
	 X-Report-Abuse-To:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TxZdZDqDZrtOvOvXHiVZc6X/LzYdx7oYqwNdGgOU2ho=;
	b=PQyR7s1+rdrWNsCwKoNqZ28rqAjc4E5dNdbr2JN3m9onMiqiW2t05Tw5mXid0PXWt3A0
	 GKDwOwLr4v0Uy8srDPcARNut+Q2HyCvEyeAqGyDV+tjt7UCPzadm6FGugUmJCB1PrRomJ
	 FQ4tS4DHMkEKohv6kulPaoum7DPUHmw20HqbuOFwwJ6IgXUrEitPd42IGSev4O0LNYuTq
	 3jL+0fuxbGVeGxc132P+AGtMlNqE3fooyKr2VaYoC/ifINBAexOcHlNEzsViu5+Irim/+
	 FuVknd6zJDNhJ957a4IHfirMNhT5jFx5Kh6VIFbQWoQT4myANT4b3BFO7aWJHmgCzlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=EfWSkyHn;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=jI4WM51i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796328546;
	bh=TxZdZDqDZrtOvOvXHiVZc6X/LzYdx7oYqwNdGgOU2ho=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I18XDUCy2f8YBJgNpePso/K7jzPASOOfgRvS8TFhxxTgw/EXyNm/TQWcCE23pwc3G
	 tN9Ur7ZahXp61lXP/XUe8KMSE2A/2WXbuYDfVHU9iPsKhKqhZggp/wcZKv9C7Q+qys
	 5Ti302nvIVXCKsWFIAffkACUDp0B/uxwQO/p8dgn8A6JrlusR4uRz/z8srsHHSCwC+
	 FbU+cwNQYtFF1+PRCB1tvmedsX+0Hxp6Xk8DgbEejXhnGAFSZmflefgkVIXach+Mub
	 2urT+kZ6/qyPwS4Jee2iuHOtv0qmM3o+fFbnbpKvX3nuIAURYejVam2j1WRmGW3L2U
	 0dNK8PEDMKumw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B45B060ED4;
	Thu,  3 Dec 2026 20:09:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2648436A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 20:09:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 17FB560ED4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 20:09:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YTFGpopHyFsn for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 20:09:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3462B608AB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=121.127.44.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=121.127.44.66;
 helo=smtp.forwardemail.net;
 envelope-from=srs0=d0ac=jx=kwiboo.se=jonas@fe-bounces.kwiboo.se;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kwiboo.se
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=kwiboo.se header.i=@kwiboo.se
 header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=EfWSkyHn; 
 dkim=pass (1024-bit key,
 unprotected) header.d=forwardemail.net header.i=@forwardemail.net
 header.a=rsa-sha256 header.s=default header.b=jI4WM51i
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3462B608AB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1796328541; bh=TxZdZDqDZrtOvOvXHiVZc6X/LzYdx7oYqwNdGgOU2ho=;
 b=EfWSkyHnMkHjtL/1bN/QUdNU2BcMjeUZryT/kfaRmOgLHQxBgsSzWDEdRGNS/9f/hPFjWw+1j
 cX0TboVj93iI2Y1wQjkpgtDskk1pRqs+hcWhK8v6Ti6C91va2hkcFijnJMUp5sIh5M692LZPHSM
 /TYsti/rEBTmNnz85WN6dP2xhpxx0y5rxwBh+BQ1/OhmtXnTxSXOVtYjMDktzjxUZDbnyvChClR
 MN4nw3RqlVZY07PRinM4iry6v8GG9RoX5RvgMK/PnDzGc0KQqyT0XsbQoJJiQbZ7rVrrXwH/5ci
 zDRMHcNWo9A5jB0MkfpL1gQV+A/hAs3AoJ+JDsPd5PWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796328541; bh=TxZdZDqDZrtOvOvXHiVZc6X/LzYdx7oYqwNdGgOU2ho=;
 b=jI4WM51ipBd9LOXQfzW/TVYQAvghAxMc1M/QrLEw+3qJHqyUHiLqmCYNd6WnAdxBpRsKAnKmz
 +K3A5IWnbs3hFyTJzlRSt4CzMBaNQmgWy/+UE9kxKWwuP3805sF4d36hn4iFQiPVIQs8Xh7H4L2
 iXAEYbocHMutGCS6g0sP4HU=
CFBL-Feedback-ID: 6b11cc5b04cbf6cac14c2b3f:a3578b03252fd9ebdedd4086ae47a40a
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b11cc5b04cbf6cac14c2b3f
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <2e4c5f16-6015-42c1-8827-b0d38d5fd02b@kwiboo.se>
Date: Thu, 3 Dec 2026 21:08:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rockchip: bootrom: don't return to a boot ROM that loaded
 SPL over USB
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
References: <20261203114139.678360-1-weihong.guan@gmail.com>
Content-Language: en-US
From: Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <20261203114139.678360-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Weihong Guan,

On 12/3/2026 12:41 PM, Weihong Guan wrote:
> SPL returns to the boot ROM for its download mode when it finds
> BOOT_BROM_DOWNLOAD in the boot mode register, set by boot_mode.c when
> the download key is held or by a vendor loader (Rockchip's rbrom).
> When the boot ROM loaded SPL over USB it is in download mode already,
> and on the RV1103 the return hangs: the board needs a power cycle.
> 
> That's what happens when the flag put the board into MaskROM in the
> first place: the RV1103's boot ROM enters download mode on the flag by
> itself and leaves it set, and the SPL a host then sends over USB finds
> it and returns.
> 
> Clear the flag as before, but return to the boot ROM only if it didn't
> load SPL over USB, going by the boot source ID it leaves in SRAM, as
> spl-boot-order.c does for the same case. read_brom_bootsource_id() is
> part of the common SPL board code, so check only there; TPL and other
> SPL builds behave as before.
> 
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
> Seen on an RV1103 board (Luckfox Pico Plus) with Simon Glass's RV1106/
> RV1103 series applied, which isn't in mainline yet. Build-tested on next
> for the boards that build bootrom.o: rock, neu2-io-rv1126,
> sonoff-ihost-rv1126, mk808, evb-rv1108, elgin-rv1108.
> 
>  arch/arm/mach-rockchip/bootrom.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
> index 1db38546d..c7dd58e6f 100644
> --- a/arch/arm/mach-rockchip/bootrom.c
> +++ b/arch/arm/mach-rockchip/bootrom.c
> @@ -5,6 +5,7 @@
>  
>  #include <hang.h>
>  #include <setjmp.h>
> +#include <spl.h>
>  #include <asm/arch-rockchip/bootrom.h>
>  #include <asm/arch-rockchip/boot_mode.h>
>  #include <asm/cache.h>
> @@ -30,6 +31,19 @@ void back_to_bootrom(enum rockchip_bootrom_cmd brom_cmd)
>  	_back_to_bootrom(brom_cmd);
>  }
>  
> +/*
> + * A boot ROM that loaded SPL over USB is in download mode already, and
> + * a return to it for download mode hangs, at least on the RV1103: the
> + * board needs a power cycle. The boot source ID is only read where SPL
> + * reads it anyway (spl.c, the common board code).
> + */
> +static bool brom_loaded_spl_over_usb(void)
> +{
> +	return xpl_phase() == PHASE_SPL &&
> +	       IS_ENABLED(CONFIG_SPL_ROCKCHIP_COMMON_BOARD) &&
> +	       read_brom_bootsource_id() == BROM_BOOTSOURCE_USB;
> +}
> +
>  /*
>   * we back to bootrom download mode if get a
>   * BOOT_BROM_DOWNLOAD flag in boot mode register
> @@ -51,7 +65,7 @@ static bool check_back_to_brom_dnl_flag(void)
>  		boot_mode = readl(CONFIG_ROCKCHIP_BOOT_MODE_REG);
>  		if (boot_mode == BOOT_BROM_DOWNLOAD) {
>  			writel(0, CONFIG_ROCKCHIP_BOOT_MODE_REG);
> -			return true;
> +			return !brom_loaded_spl_over_usb();

A better approach is likely to just return early from this function when
IS_ENABLED(CONFIG_ROCKCHIP_EXTERNAL_TPL) is true.

Normally the first blob that runs after BootROM should check for the
BOOT_BROM_DOWNLOAD flag in ROCKCHIP_BOOT_MODE_REG, then clear it and
return to BootROM with x0/r0 = -1 to trigger download mode.

This is already handled in vendor ddr init blobs, so there should be no
need to do same check in SPL when ROCKCHIP_EXTERNAL_TPL=y.

Running a small emulation on rv1106_ddr_ddr2_528MHz_ddr3_924MHz_v1.20.bin
also show that it already handles BOOT_BROM_DOWNLOAD, however it does
not seem to clear the register before returning to BootROM.

Unicorn emulation where BOOT_MODE_REG (ff020200) reads back as
BOOT_BROM_DOWNLOAD (ef08a53c):

  [ff6c4a4e] R32 ff020200 -> ef08a53c  PMU_GRF
  stopped: pc=00000000 cpsr=800001d3 r0=ffffffff

and where BOOT_MODE_REG reads back as 0x0 (and UART2 access excluded):

  [ff6c4a4e] R32 ff020200 -> 00000000  PMU_GRF
  [ff6c118a] R32 ff020224 -> 00000000  PMU_GRF
  [ff6c4b0a] CNTFRQ <- r3 (skipped)
  [ff6c4b12] W32 ff2f0004 <- 00000000  TIMER_HP
  [ff6c4b1e] W32 ff2f0014 <- ffffffff  TIMER_HP
  [ff6c4b20] W32 ff2f0018 <- ffffffff  TIMER_HP
  [ff6c4b26] W32 ff2f0008 <- 00000004  TIMER_HP
  [ff6c4b2e] W32 ff2f0004 <- 00000005  TIMER_HP
  [ff6c1078] W32 ff538008 <- 77002200  GPIO1_IOC
  UART2: DDR 7a228454e5 wesley.yao 26/09/04-19:58:50,fwver: v1.20
  [ff6c1246] R32 ff3bc808 -> 00000000  VO_CRU
  [ff6c124e] W32 ff3bc808 <- 80000000  VO_CRU
  ...

Regards,
Jonas

>  		}
>  	}
>  

