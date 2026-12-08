Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AA7606A333
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bquSPhTe;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dlLQ9iKw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65CDF80FB9;
	Tue,  8 Dec 2026 18:05:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UpGXU4DxCE5W; Tue,  8 Dec 2026 18:05:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F4F280DBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753126;
	b=oMb0TDUD8dgbrYvtFUl6DStpwhTG7TejwqMlYHmCTS5WLQfF1AiVgQtDjGH98GpDm0fv
	 g9rmLYFztKhE7YtpKK5+gt1kFgtDQ/NOLECBOwhGhPglkUJLW4eyL5ueP4xB9xn/GriQ6
	 Q0/RrGYBaFPddNDBd5A2yMUlq7Hz/75GhmkJkZPTnr/qvRAE7vTyAk1T90MJTeM5XV7j4
	 Vf2ZRxLQbqw28O+1Z2KtvmNyUFaxVpAocMy2/1Z0U6CTMh2rth6PZRW1fd1HhTv8gTq+K
	 6WyhUjBF0seDb8RwKBx54Q2rprm4EXwYrVEB3x3sn/Y3LqINNSWfogYS3bfxKGVX0EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sYS83mRsSgXNibgQZxRWIKMlrxk5OQXYdiO/PJExnT8=;
	b=g8tXzJkt4vcumf/DNKdPEfr1aeKWYKvwcE1aRvUE9gkyTL6qzBxT6S1/fegL4NbJWrmQ
	 aL8sYLZpZY2OOR8+doHXODJfz79lOR0RZILJ6pIXA+fSNPIP+SzJeE3ff09Mg2SbZ7kuY
	 l8o5DPkWUOv/TvmqrBNW475H3D6DvpUpsVrxfzJbnk8Ug3kBlSGebtr7NTLPB+zezOikH
	 Zq1gqqTiwzUCy8S9yL4nm0lX+JPOiVrq+shLrawr0eFC6wnDSNZ0DFG2W2JofVKpiqlLq
	 ggQ4PE+2Xvo8vR6DFp1HzXmKpa3veQheRICbsqFYzpuZ/DUm6A1oiWBlu+v8v95UNwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753126;
	bh=sYS83mRsSgXNibgQZxRWIKMlrxk5OQXYdiO/PJExnT8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bquSPhTexpAFwtAaWpPbf1AXhE0G+79rEsWh/wwkeqxGnpEvf1xx33MPKkZAquNgr
	 8O5Rpx4C8aTVKt2PViUy0Au7qZwEUlNu+LJjDA26svZTIk+967mhMQEehMbHL4rfps
	 3u5HNneWsTdFhXgmm+6iPGrdUYtpzbIeZUpyuBTwv+RW12hK0fV1CG9NnWQeds8zgb
	 iAT2vLAUyrB9r3JoPC/i2lUR5aDBBL43z9CwozRUOHxnHTSm5rzFaZM0sCBJ+/m1u1
	 JmCaUJkiIW/bimjFSrCRGIoreH031sjCrfpGMpOlrHAztdrmU/K+8S5AIB7QEqM0Lt
	 uW32OJgH5nPDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F4F280DBC;
	Tue,  8 Dec 2026 18:05:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 321D4325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:05:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2317060668
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:05:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RHy2mLNNoYW9 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:05:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38E6B605E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=dlLQ9iKw
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 38E6B605E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:05:23 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18285e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 10:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796753121; x=1797357921;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sYS83mRsSgXNibgQZxRWIKMlrxk5OQXYdiO/PJExnT8=;
 b=dlLQ9iKwzSkvdjWe6cXbZBpm/k89cxFJ1gHXuctbeWrjv6j3WHwdyIMe19dZjPsLbc
 TZaOkdRjOfkkzOeqwzG8YqIpXwZNvlaV3hzH06NQVCzVBJ5IwBnSxyiFUABvb90bbyY+
 aqIhiXEDZkPJJJDDjncH1uBI06UfSKBPGXIio6xDlH2J0B2Fezau4s0B6zgvPAP/uE6c
 2UY8CCM1MlUoiNpYRtofzfbFdtBnp8mnog476jt0PGHZ8eJhhyFYPZifTCoEsVnP9ibb
 /gOvZjAAZnmeP0zgsT7nLbnksIiBLbgG89QfEZP99Ox2I/PqZccIKwKgswqMJ4obHTJH
 DPRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796753121; x=1797357921;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sYS83mRsSgXNibgQZxRWIKMlrxk5OQXYdiO/PJExnT8=;
 b=k00mkVtcfFogOfuEft1WzscgNmbq0Kvg5ogGRUowoNgIp35Q0+tP+Qvb0tel8jIJ9f
 TiCg1JZpcVlBTNmW1TvOVPBsMmUFzaHy9Dv7rgGdtx9820CvgKD58j5rca040GshpRf7
 sDes2d+qy2CR2YjBSOY++av0gXONkEsUG/MYIrFA0DXIacq3uKb7obLoChZXboVim8dv
 +gJ/qNJsFwto0Q3eHsNWAYYyy7TdP24ghwLp+o8Rgf+N6C/7m4JI+EEAdMALoZVEWgX+
 Btjl0d9ohZN9Y3nPSOLHEdvIQM7QxwN3/HNc+zGOI+cy1Cub9302o53eLGWGAOBSBHH1
 zsPA==
X-Forwarded-Encrypted: i=1;
 AL+hErE0dV2UZwVk/Xnw5Y6T4Ux4wH++27pStg14mwZv13ZEBFuAyQ/BT6i5rGDxq3ZmGjMAxcPMEzE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9hYzxhZB61oo2UrmlcrI+XmYiwMcaKziCpWL7pW4AvuDui87K9
 ThMI9jIo9qVU3U+WsKuo+f6hzuVb7YsMt6HRu6jsNP7SRyi+0J85Vj79pZ6Su5jTxhg=
X-Gm-Gg: AZFdTZeacI4OdIObUftZqi6S5XDpBci90qlb2d5K+20BNLTo3qTOnnnmG7ZT4293Cca
 mvqjac7F0eqbRX+ZJ9q9WbqW/oOboWBMxpaKWSHXfLXyLE75uxUJXxGusDi/NG+zIxiTgo94Hrs
 zvPvTlte698kCnG/Qs3VTvkBJAojwar2d3NY5KfRdUzit4IV9810k9IdXzQlvmmgrN8LuOLAMih
 fhCtQ26JQapmxmcKcpmoqbYvlemPq6xxlE1selD5U6gPDgX52cEx1L0Q3hcFpRrK7bJDnu36jIw
 6r1jA+Kqr/j65iKR92a4pwj/5c4MmrZgvLw8BotxAmkRGmzXJHwCBqhPKCxCzVgThIHyjyy9Fad
 /4WIQemllC6/2FvwiE+kDUi2RMQWNWcOGzyz9nTPhPxHQEzkPJnimz8fJxIZVzDH1Q/Al9ERYa2
 SvFfj2dtKiZC3azJX89rIQeRQ6bY2R2x+F5KVXGY/Sffv9YTmNv4NiizCriYSz/uqmtI8ZWQtrz
 iT5NZP0eZ9BIPr4r5SraOSyD1H6uLuhXceFF4LETq7by3ROKIywx7vHnuhARj1oPAV22pYirRpf
 fh8b4ZM3X/RS/0MfaNveCoZLHupmlePn8A4KWSj9Lcwva0xe9ay2nNrofsITYybzF21DgMBfgcE
 x2JdPT43kdQ4xUfr9RswAwgf9sF1e5i6lSYA+I7pHqbeZJsF9rKEqMEYTPRUe2tA2ZVM78qMAlQ
 GxLep1
X-Received: by 2002:a05:600c:5486:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bc0ed0cd3amr2677115e9.6.1796753121450; 
 Tue, 08 Dec 2026 10:05:21 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:33d7:2a6b:f6c9:7af6?
 (2a02-842a-9e22-0101-33d7-2a6b-f6c9-7af6.rev.sfr.net.
 [2a02:842a:9e22:101:33d7:2a6b:f6c9:7af6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be58f7sm635810f8f.12.2026.12.08.10.05.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:05:20 -0800 (PST)
Message-ID: <dedadd51-51c6-46eb-b0f2-9134e4683dd4@baylibre.com>
Date: Tue, 8 Dec 2026 19:05:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] configs: am57xx: Switch to upstream devicetree
To: Tom Rini <trini@konsulko.com>
Cc: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Stefan Roese <sr@denx.de>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Chris Packham
 <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
 <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-5-c4a23003593e@baylibre.com>
 <20261201194740.GX3176972@bill-the-cat>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261201194740.GX3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:47, Tom Rini wrote:
> On Tue, Dec 01, 2026 at 05:51:26PM +0100, Julien Panis (TI) wrote:
>> From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
>>
>> Switch to OF_UPSTREAM using the upstream devicetrees instead of the
>> uboot ones.
>>
>> Upstream has all devices below simple-pm-bus and ti,sysc nodes, so a
>> few more drivers are needed and omap5-u-boot.dtsi needs some fixups.
>> ipu1_rst and ipu2_rst don't exist upstream.
>>
>> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
>> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
>> ---
>>   arch/arm/dts/dra7-ipu-common-early-boot.dtsi |  8 -----
>>   arch/arm/dts/omap5-u-boot.dtsi               | 49 ++++++++++++++++++++++++++++
> So what is the plan to upstream arch/arm/dts/omap5-u-boot.dtsi content?

The #ifdef CONFIG_OF_UPSTREAM block in that file has three kinds of change:
- bootph-pre-ram on the prm_* nodes and on OCP2SCP1:
     bootph-* is a standard dt-schema property now, so I think these could go to the Linux DT.
- The ocp2scp nodes rewritten with compatible = "ti,omap-ocp2scp", "simple-bus":
     > U-Boot has no driver for "ti,omap-ocp2scp". That is why the file overrides the compatible,
     adding "simple-bus" as a fallback. This could be removed by adding a small bus driver in
     drivers/bus/, with a match table for "ti,omap-ocp2scp".
     > For the two different paths ("/ocp/ocp2scp@4a080000" for local VS "&l4_cfg / segment@0
     / target-module@80000 / ocp2scp@0" for upstream), I don't know what could be done TBH.
     Any idea ?
- /delete-property/ assigned-clocks on l4per_clkctrl:
     U-Boot has no driver for the DPLLs feeding abe_24m_fclk. This is a U-Boot limitation and
     should stay U-Boot-side, according to me.

> And, are there am57xx platforms not using OF_UPSTREAM after this? If
> not, we should make sure it's an imply at the OMAP54XX level, and so
> drop the ifdefs. If there are other platforms, can we CC those
> maintainers and see if they can easily move to OF_UPSTREAM on top of
> your series? Thanks.
>

After this, "dra7xx_evm", "dra7xx_hs_evm" and "dra7xx_hs_evm_usb" still use dra7-evm
local DT. So we can't simply imply OF_UPSTREAM for OMAP54XX and drop the #ifdefs yet.
According to board/ti/dra7xx/MAINTAINERS, the maintainer of the dra7xx board is Tom. ;-)

Julien

