Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C5D606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iIUn4XzI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oU/ttm0v
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA9BB82393;
	Sat, 19 Dec 2026 07:24:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TdYBu66urKbr; Sat, 19 Dec 2026 07:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B50E8239A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665080;
	b=jtqSj4XBmEui8Vcrsan8+USwIVa9GTNlLog8JBHn2laK8QvXfTp+tfuInvIqXnAO1E2G
	 fc9h2/QsKMofuXHqRmcslbZN+TKGFnVRSfm9mIiM8yHPa5ugy6byC1J1rmjqA2OqIdNzE
	 GW8Oj0aOEbHHiIcYyjIXFF9Ec7cLFESsU6Ej2OoBWU8IyKcD85xGrtj7M8V1+FqF2YE8r
	 86s4Y2w3hIqi7P/y0aZCK/XNuIy1wucj5wuP56SvBwNOwX62COnBoPQrBZJDdBoNRQiVL
	 EC916tseRobg9EEKMdZIG1cyXKB/TdLpjnfcYq0lbqKwT6A4UK/3mmeB474S4mNpLew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=e17B0gjwo493DF3Jy3Bf0GjFssiq3miSAmjFr0RGUjQ=;
	b=GdhxPPPuklNrELQlX8FL9pAFtSjA/LnT02MDYIPa0n7G7naylsfncSZdCeKuP+0LLGfT
	 feteWZEoyg770/uf4P+RcWZST2cEsIyxw/nA//GOeXotdsp5WYEcTbWgCSfMfKjBA8EI/
	 gfAT3OXGC3rpWAL37wcQ6SgJSe9n1ylD3r+kzwVdlZ3b1M9t3RRIZv7SVFPBz46mDNc7/
	 efwpv8EOZjBpWJzhlK7lD/Jx9jXWFXi/BpwhLv497YF6sI72RJRPePAwmjDaBh/CzOeZr
	 FndmqPismKGKLALhuVvF9lmQl1J+hFaVc4UZiNYPqqrxnf/qanpePbZnITX5j+R0IzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665080;
	bh=e17B0gjwo493DF3Jy3Bf0GjFssiq3miSAmjFr0RGUjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iIUn4XzIvwasNBsiOOmxzwKQ3zhG2kuK2fZinIYN27+4+52NpYemWzHvxb+jnltAn
	 FV5rxY4kWWr1pIM+nIhPurUyARsUTmEYPNVmGs+oGv7LjNVneMg/vySAv7S6t+16Kx
	 H9TmSH0s7eMJyMNuDVRJe9kCKmM8vRCMvTU1wAOiJ8QDFeP/lPzNIT3L+gVh+wi3Wr
	 P38B7TqjqeYU13Ey0kVAt/6Y1lqHo3T+NguSfGevamh1La0lftwPwCNWTAeqFaK4Ff
	 gHjTGgLgTs20sngd/7O9oN0Wo4160TLQmIaGQ4/Km77ehSw6dJ3SBOX6j4VdL82BTE
	 4p0xo9p3ZBPHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B50E8239A;
	Sat, 19 Dec 2026 07:24:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 996556C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 96F3440D01
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VfiWp-hV4xov for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:43:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0EF3740D2E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oU/ttm0v
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0EF3740D2E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:54 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b9b386a93aso68710a91.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648233; x=1798253033;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e17B0gjwo493DF3Jy3Bf0GjFssiq3miSAmjFr0RGUjQ=;
 b=oU/ttm0vCAxUo65cGRfaYXX/5ivNCm+gZTMp33J1aqxEJ4gwCzIwVjN4Hpkf0rp4WD
 XDBTMoI4FQ/O5enST1Ix9bQTtKaFIRjdfQXsXmlfbf7XrSlhGa2M+HNPobU1IxK++w9T
 TZrIeFovW9c2dgoandFQjPKBkJA8U/aSMXRBrG2zW4Xp17pHh4KJmtoV0BT9pl6s842O
 GAd/20Qztnni95d8Mj29H4egGW1wC8F0H1K/4g8SUp4ncFv9lwyHysN73RqWQakB5Nj2
 KEvyg93ATEF9V6yqFuUAtgpVSkHywBH/mPDvNpTHdojiQg5mVs754JICIdwRU+icnF64
 AACg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648233; x=1798253033;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e17B0gjwo493DF3Jy3Bf0GjFssiq3miSAmjFr0RGUjQ=;
 b=pmtPEo5vv4Zt6nTAxCX4fj/kTSDUI4qFm5qVwV1lxf6x8v8s+hvNNAe7ys1b1nHdOQ
 GF/3g2t6o4uN04VqMp71pPOWtxXuq8wj2ZIQCmsy12y/l7FlXdMrJ3k+god9V0FliX97
 NSW+k7CoSSwmA1pZ7DXrA0OvteDAmqavYqKEjzwq67pmJmFyzAxDyDTKlpVauozQUjow
 h2nYfHw5Kq58BbU4qD7NdY5ED2Jt+XERNObMakiyao856/JE/J7y0PooWqg/vfSwb7ak
 UfmnaQEsRd+DdHXiw8H2sY6druLYyf+CihPWsKwo//kuMKhxtwLyWL8Iqp/CODXR3J2B
 BR8w==
X-Gm-Message-State: AB4q+uHjQmlpvqr8VYGB2GFZAR972DiJgkC79te4qQ5tDXlabeqjovbN
 N0WQuLTgzuzVlunaYeST68q/aq4LvQ74WULwXYPMg2rhn9/O5Otr4oOq1obJ1ItPNs4=
X-Gm-Gg: AZFdTZf+dvxXu0WpwfsUEU080Nx7cr3MvhHnf1eR+7anGPfKAs3x3gkZgqTb8EAw5Q+
 FbiP9asQKOGPBzwVPJbjKndwpwH74UoJSLnnSh8aoXUaQanrhiSlrXQ6YLP+zJNQfo4wNjRtdN+
 fUfDxAwQIASl7HDcreMkjkWdL2C4cKtRTHSRXAA2W0Uf4JJM/3gZF5Oc0gNtW92DNuhZY+ZsWUQ
 6NI2YEqR3Q/nYT8j9XOKVwDuyetvlNCCGcvlT+s7QymUC4mxcN5zWXKHZdHTYdDPaSSuRKMvyFI
 pmYxpnKOzUAjQKROqwiANvLgnBHt497P1HiT3yDVa0dvOH3vaAzr+HTPjVfvJmdQVbDTaxOKaEP
 rwfDlJDXUg289WgH4K4toisOnMcj0wC79V8h36a9B3Ri2sqt6yrAj/ySRoShKXbKTdMPX9hPBX/
 1jZerl9Ri8bOuFwM7j3aCuRe2bAr1IH+gKDmG/wVx0YJYkUksUFu5sMK83S4iQpaVU6oLctdwmI
 i6N7cj5ziZmh5Ked47NOvhCorRuasYnI32pgGQrwqXV4yuvbBdYW1LcVOAJOArXHsNjgjkVNHwn
 u6CQc3iqyif+KmZuKGRZ6AeATzQqXwoe6STXl+LmBNjZDG7sdq8Whaiszmp37QzIA2xLSjhCZAk
 X
X-Received: by 2002:a17:90b:35c9:b0:3b3:b6c3:ff5b with SMTP id
 98e67ed59e1d1-3b9b3af88d5mr444123a91.36.1797648233389; 
 Fri, 18 Dec 2026 18:43:53 -0800 (PST)
Received: from morise.home ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b08d8900sm670923a91.11.2026.12.18.18.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:43:53 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Yao Zi <me@ziyao.cc>
Subject: [PATCH v5 2/2] configs: spacemit: k1: enable Ethernet support
Date: Sat, 19 Dec 2026 10:43:26 +0800
Message-ID: <20261219-b4-k1-emac-v5-2-3c0fd2718feb@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-k1-emac-v5-0-3c0fd2718feb@gmail.com>
References: <20261219-b4-k1-emac-v5-0-3c0fd2718feb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797648196; l=982;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=SEgdfmvFjp4XPbGhjC17/bkgDS2VpgygHI8bIEERvXE=;
 b=v9IzCMkiknDtq1n4NtR5BgiGgaPxi+vPXqDSMbEvpYDczpjEWEcScgRPbcF8Cg5lBGmYOuRqO
 Hye8FmP0CnwDAXpwAxOuf95nJNmXU7NU/R5+BWBOxvVECIXFfv6rHcN
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the K1 Ethernet MAC, Realtek PHY driver, and network commands.

Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 configs/spacemit_k1_defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
index d9cb6c8cebc..ce0ec4e80f7 100644
--- a/configs/spacemit_k1_defconfig
+++ b/configs/spacemit_k1_defconfig
@@ -53,6 +53,7 @@ CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x000a0000
 CONFIG_HUSH_PARSER=y
+CONFIG_ID_EEPROM=y
 CONFIG_CMD_TLV_EEPROM=y
 CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_MEMINFO=y
@@ -64,6 +65,12 @@ CONFIG_CMD_SPI=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_EXT4=y
 CONFIG_CMD_FAT=y
+CONFIG_CMD_DHCP=y
+CONFIG_CMD_MII=y
+CONFIG_CMD_PING=y
+CONFIG_SPACEMIT_K1_EMAC=y
+CONFIG_PHY_REALTEK=y
+CONFIG_PHY_GIGE=y
 CONFIG_EFI_PARTITION=y
 CONFIG_OF_UPSTREAM=y
 CONFIG_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-musepi-pro"

-- 
2.56.1

