Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D599C606A338
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUhvoZGS;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=jhLgrKGI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7788A81F0B;
	Thu, 10 Dec 2026 13:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ygs86Vp4gP83; Thu, 10 Dec 2026 13:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 375CF81219
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911115;
	b=JiTdotEv1Hfk8fRD2Lj93y1MhruesO9BYsQZeqgfA19Ohfm1tmbwnGXF6VkTPxEQe0HZ
	 c3MNuZ/lyqKp7FGZEpDpGPXp6T/7B5RnyE4240lKBJtnBWvTY+atkuabuQbCCEEEWDCpe
	 4/nAtb4RKn3nISJs7CSdkBic/CVri6DyLtH0w6bWVGLAKLnrQBgO+yZJ9M2I2G2gk3kac
	 sf5OspSFMJr2Hh475o0Y+l2HLS7E1wX9TMsZ+PrFgFD1DBB2faHFibzJ+wlicVZRkxdr9
	 BFPkAPy8V36Gh7mnUVAbd8qou4lKzBWiudOVCwpwL2l6MDPbsO/GnTzr+om29zpFf0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kQaN+SNgN1K2eDLznJk0K9j6aTIrTy2SF4r+6JmYbsY=;
	b=DbdN2tvUoWAS3EpCmfwVXeNy4OqrsqIhLwsSpond0FcAMe4fQ9VIP5LXRnS7yoEuFFv7
	 gsqMRxBVFtl4cTjT/mb+D/evlcTlOP/R7GcpP/RwuTWMn/GujTDuuuQXL0ik4tKOi11lF
	 NDbIvXQjYQbkdYqcYzxo5IemD9gGkO8DU5QLTqXBphRx9I5hTyTJuajT4+TjRxWd07Ilb
	 iVVykLULhTRdpfnf/g7QQrVo5ROc1QHPIjnKXlbuoUl/rIcaZjgm47pOES4Wf5Ap6iGmx
	 +sHbwI9VNax2/busfhpwu0YtwFdB9SpFLxmrsy5vWgVIWGaZWt8lfWnx7aWDX88EvSQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=jhLgrKGI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911115;
	bh=kQaN+SNgN1K2eDLznJk0K9j6aTIrTy2SF4r+6JmYbsY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUhvoZGSE1YcJ+yotbrN5ZyccW8ulhT32hHJvTy1kVvW4Kablf60ZYcnpJE2O4BkH
	 +a6ltRK0JQ1yRR/pon1kZRI5GYxvJymDNDoYrabV7vFShYEJwS6kGdhTzRjYe2TZBY
	 RVThldiHHfJ1cg7EA9+zItZ6Avp83yBt4Ep5fYfMrxL5Pv8z3iX2Mw04CiFewhWXTc
	 LxQE9nm8qeXQe1IDkl+NEcrqau8riLljNkTs7njbyrR1vD7bIGqOMd3kUVww9hKCZr
	 3rKb2xcKT367CN0ERM0zy/q2B0qAfxyvtXRdRHKT0xxUtRuFaCdaXWrz3g0FX54aJH
	 Rz/oDMp4me0lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 375CF81219;
	Thu, 10 Dec 2026 13:58:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6975478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BC2B281219
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tEFIDatJnLW4 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3EF381169
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:8e30::42a9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:8e30::42a9; helo=smtp-42a9.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=jhLgrKGI
Received: from smtp-42a9.mail.infomaniak.ch (smtp-42a9.mail.infomaniak.ch
 [IPv6:2001:1600:19:8e30::42a9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F3EF381169
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:58:30 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlZ6q6kVczTwF;
 Thu, 10 Dec 2026 14:58:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796911107;
 bh=kQaN+SNgN1K2eDLznJk0K9j6aTIrTy2SF4r+6JmYbsY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=jhLgrKGIZb1e2SDHYAfyhfEXs4xw1ioOsBcYKUqfwXgvDdogRCKf1tKiHksnidumU
 E5Q3yFVptFfa3qvaO9pM5Bh4JE3Ujd5GoIPuzjNkMxYB2zb8TKtSvbT6UnbbtOrOlZ
 4K1HNEX2+tAqy+FpS5685VhstufBi7hc/WTPXhuOaXzabLH7VfrmkM8JLK4GL6K92c
 v99vxjmendjUvQxazS/Pu69vfNXp/fXUcLtjNPI5dFwaUy+E3J019uQCkPCFsoAuqM
 kat2FgvsCVEhGxqsfiqlQcX/f+fZHYIENn5Tvg+++TQALB8Ran6YwB+fnoiLXfXPA+
 0aM5XASPh+X7Q==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlZ6n1TBwzwBF; Thu, 10 Dec 2026 14:58:25 +0100 (CET)
Message-ID: <7d789ee4-c0aa-4996-9bf7-3b19a9ae0ffe@0leil.net>
Date: Thu, 10 Dec 2026 14:58:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 05/11] ARM: dts: Add the RV1103/RV1106 devicetree
 files
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>, Ye Zhang <ye.zhang@rock-chips.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <1b4114a8d94de1fbb09674ce5697363b1bd899cc.1796900951.git.angelo.compagnucci@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <1b4114a8d94de1fbb09674ce5697363b1bd899cc.1796900951.git.angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On 12/10/26 12:13 PM, Angelo Compagnucci wrote:
> From: Simon Glass <sjg@chromium.org>
> 
> Add the SoC devicetree files for the Rockchip RV1106 and its RV1103
> package variant, based on the devicetrees in the Rockchip vendor tree,
> trimmed to the devices that U-Boot supports.
> 
> The files come from the Luckfox Pico SDK [1] at commit 824b817f8:
> rv1106-pinctrl.dtsi is a verbatim copy from its U-Boot tree
> (2017.09-based, with only the pinconf include path adjusted),
> rv1106.dtsi is a trimmed version of the same tree's file with the
> camera, codec and other vendor-only nodes removed, and rv1103.dtsi
> follows the pattern of the corresponding file in its kernel tree
> (Linux 5.10.160).
> 
> The clock IDs come from the rockchip,rv1106-cru.h binding merged in
> Linux, from dts/upstream. The reset binding is not in Linux yet, so
> the SARADC and watchdog nodes have no resets property: both U-Boot
> drivers work without it.
> 
> The RV1106 devicetrees are not in Linux yet. Once they are, the
> OF_UPSTREAM mechanism can be enabled and these files dropped.
> 

It's a requirement for Rockchip platforms in U-Boot. Please work with 
upstream Linux for the Device Trees. OF_UPSTREAM not being set should be 
very strongly justified (we have a few boards that require this for 
variant detection in U-Boot).

Cheers,
Quentin
