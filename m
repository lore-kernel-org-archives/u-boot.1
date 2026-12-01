Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B1F606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Di4SwMr1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QutiCfZ/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F11481F1F;
	Tue,  1 Dec 2026 23:30:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9pRT3YksatUD; Tue,  1 Dec 2026 23:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A541F81F1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796167817;
	b=PBIzNb5dmHlaELJaF2HzYtH6jh0ZuMj2TzK89ob4wCCw/Pxyy6QOcWf2hssrAf2HHNwH
	 b52tTQ7FO7kTmwQNkzEN6F45QTgg5zJcjLvvrO9PwH80B44b2KhXnSlYLTYE3TFHaOBSY
	 Rdavzxj2ypichnF8gyeM1zLToLq9SCWoz/U2oi2Md0k1xGtQniPh8yaRW422EEIU4R6u4
	 fVeNkHACy1YuNiwfGoVDuHUdP8c/8d3W2I8Zx1VWU/Y2NAuN9Yra5WoIUIEcar672shua
	 GEeLXrnOiINb9+zhkjm1cnAzyWcp2XJV0IUK98vm9/hYx0XI8h/2d8URCBZEKVXO2Yw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796167817;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=77V4YO4NN2Pu9XY16d+AMOuHFWGswcaU9eBxiiD8KvE=;
	b=QuBkFJY33B69FDR/YNDa/fu+rEghyJruBQjl8IQ6/KIniU85jiNV7CXbMIi49GG5FE2U
	 rjJjzlGmK1kued1tGq8eHLam9IQVYrqMe6EobqTPgTuIC0sc9tEiVStrC22YEULICdbiq
	 qtPi2uX82C7PITY3mmucz33xhK0nh5pg7tbfzwujJaNPRvq6w5dE0DyAWEAeCsH9jHBDk
	 a8s00slck5989wlbSd1KbYa6U8ZGWYIDPu+QeDAbPqMTUW+buGcRxrfR1jNlHeH53MjQA
	 n3kdiYX3hSg5yWJz7iCounLmP+IbORCdk8o6u6hnxGgIRgkS4RVCTLziOR3tZXV+DZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796167817;
	bh=77V4YO4NN2Pu9XY16d+AMOuHFWGswcaU9eBxiiD8KvE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Di4SwMr1EO8XzGNMQg7jnP7d1SXCi2A16dEjs+A9aRmT8RJk6cGvl5zgf2/M71zSD
	 5zDIOvXk5sYbdLmc4b2eJKStEHbc500tnwebK+J1Mb9C5P0ZMpUuuAZ7azfrd0nZfa
	 4QVapxIlZVM7LikX6SrJnOrzbr12pTPSOgPzAQ/SPkMtbBQzC9HnWSu6TxxUwOYouW
	 w9Pymm64O6i5kD5nhZ8bBW7IxcR6t9u6Cq9lv025T5dOBK7Kx9HwMPr67kVv486yBO
	 hhSrh3uBDJzBSNf5uDmh5kKV20AslQO7Im4P69fIQwciDBNM7KwLkLyGbe84xeJSA6
	 dhUjRqp2w9vJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A541F81F1A;
	Tue,  1 Dec 2026 23:30:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E32E32BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:30:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C8E424038B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:30:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mWyMpXrqcC82 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:30:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02BA24018D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=QutiCfZ/
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02BA24018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:30:14 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-475920b9ca2so4054321fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796167814; x=1796772614;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=77V4YO4NN2Pu9XY16d+AMOuHFWGswcaU9eBxiiD8KvE=;
 b=QutiCfZ/O4E+5D0YGWWkxEKerihNnK/Rzm9wurcPXbZF5BQVED2dQ4CpYB0S6viopx
 BJQPbt2ipFT2AhFqdyXDNSWYesz2mL4vhrSuQ58mKByRop9yk/rMp/5SStMYelSwYZR6
 1QdszykoPqNKXOtWJjoB4pd2F9Vw613mu5LdbbNASt3sgMf14hHO8H/Qa+0T68/ye9KC
 Hjd+r31zYNfRD9F+LxD4qNhnsQvnWaHq+hqYvjR1JjEZr49bwchrxtINGFbNLBqWb5cv
 z83EPvVdykjZOTJPEEben/v503z8VMfQ31d5BK0WcxtLYIlVYz9fTNkg4ZBVfOTDjdoX
 SOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167814; x=1796772614;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=77V4YO4NN2Pu9XY16d+AMOuHFWGswcaU9eBxiiD8KvE=;
 b=KWRsMChUHuC6qwzyrxSZRjmY3c3eUjnscjh7sW/oOo1NNRLPU5DVWqNCPxaQXc3k1s
 HBJ1LVLHl3kC2bUR16MQoRaONTiyWdpDqpZyVLldk0yXDSDGPmVV6UoahHnH1kTl6mRi
 oGFzQCgrwZnRI7wLY+qMGwBygBaPhyxBun5XaHN3aH7apSwr0iKIDgD9Vt8GtnmHrbP2
 LGDUlf9VHJej/ylXS0eA4f4wz9H4ynQ16ZhP6Tma1ntWd80pDilbvNdoLtFy9H5TD47J
 PARz/T8LuKAbt9izwna0AjsXfFQR4DB0YfZVOUHD7ohjuFif4CjJVKvvrracE6bYYM2j
 5sbw==
X-Gm-Message-State: APuU4Z8ANTnNEGb1Mqd9I5bfd2RtGoB5hfdf80cBc+EM5LgDYlHExrNQ
 ux2RSc6IV11dTEuCdpzvowG+4iFDRilQ5zLwb375YdB1aPweVcVWabPyMqMNJT4OJehi5/ooqzC
 Wq1DU
X-Gm-Gg: AZFdTZcVws+nSDL8K7Mlj2G08aTEit6/AzEXnhYrHR790uBKxYbnVljSBA+L1QHFZU+
 cbHiDirhuR9r9nmcmeQsogakDgvkqtdTF/3N9Q6awQ0Zfxg/OIijm5tthODEa3LqVrrtM+uHW/u
 WLppQhaMUC5BHOpmNypas34lyF5BOjoWdtrC7S7tNXPS8Bdou3UV3LH34hSO3kuv3C27kn15jgv
 78tk5sPxxru0mYnqbUIw7vcgNM5QMRSl7J/E4nqL/LpJFTETDcK0wJdJHRP5RIxdtpSHa2bQQHR
 CkiIvZK8e4CzGXjwQci70YsWZfpY3ci5dEMkVGcFVXSVqG3i1kK1dgxwoaFejmnEevtq8/v5eb9
 rjMbOlrKMvZLJLIHn6b4MRmbQd5hjscizQ5wgl6yxiuGN6FLkqihOUB/6xtv4TScuhhMeb+2+XX
 Xyg+/XR8P11IkZAIq+PLeQa41f1o5oP4qton6qgZsO47cSn63fL9rLux1WmNwk0mntw7/2l6zGi
 P/BopptOhCrUk9Mrrd1p/fk72t6SMBXQoWT/7hrJaqcNTPKmAZG5J2b5KseQD76au4myLE2lN+c
 5LtlNT7uZYcUfVwcF0TsIFtPCo/9ezqo
X-Received: by 2002:a05:6870:b025:b0:46b:b3f:dea6 with SMTP id
 586e51a60fabf-4bc7ce79723mr34207210fac.7.1796167813999; 
 Tue, 01 Dec 2026 15:30:13 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5edc52aasm35756944fac.4.2026.12.01.15.30.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:30:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] binman: nxp_imx8mcst: allow enabling fast
 authentication via environment
From: David Lechner <dlechner@baylibre.com>
To: Sergio Prado <sergio.prado@e-labworks.com>
Cc: u-boot@lists.u-boot-project.org, sjg@chromium.org, 
 alpernebiyasak@gmail.com, festevam@gmail.com, sbabic@nabladev.com, 
 uboot-imx@nxp.com, marex@nabladev.com, jeremie.dautheribes@bootlin.com
In-Reply-To: <20261117091521.3743071-1-sergio.prado@e-labworks.com>
References: <20261117091521.3743071-1-sergio.prado@e-labworks.com>
Date: Tue, 01 Dec 2026 17:30:00 -0600
Message-Id: <179616780029.3054856.1353799386584749513.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3646; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=UkMCpVEcGXmVuuanHpl5KzWZdXn+YSLhTJP5n9kQlCg=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1h7UDT7a0mACg4Gf8WAz9IcWmXf0a9bvv+qM
 xTVhRvIrv2JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9YexYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AYAkH/RpHXX+KfNUQ7dHZNfxNZxTrFxFk7FBC+SZicEp
 VxCLgRM8yek5/ZC/b+etFadWkkhbmfrk1EEN3vwAPvB1scFw2UxwBPA8YTs6thcOGmZ0qnIodDs
 2B1HITre9mQCmYhdMDTqQfD2740icAg6caAOvmCzH0qT7J0DXTHbIor3zk8d/tkddxsLJsyIy1n
 5qiLRgaAHAnOIaiQF6Y4zikR1IYNG++9OYrwDuajSOcXwYN9BHE7YkzBS3ZrS7dxnqjHUWz4xuc
 LglqxOpzCuP81u4KuRmt0ZGVyYBycSnjwRsypPkhO8P17DJng45PtrbaUAGwJfzlwUJto4bNhXG
 +IYo=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> All the signing parameters of the nxp_imx8mcst etype can be set through
> environment variables, which lets a build system use its own key
> material without modifying the device tree. The fast authentication
> method is the exception, since it can only be enabled with the
> nxp,fast-auth device tree property.
> 
> Add the FAST_AUTH environment variable, which overrides the device tree
> property. FAST_AUTH=1 enables fast authentication and any other value
> disables it.
> 
> Add tests to check that FAST_AUTH=1 enables fast authentication and
> that FAST_AUTH=0 overrides the nxp,fast-auth property.
> 
> Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
> ---
>  doc/imx/habv4/guides/mx8m_spl_secure_boot.txt |  2 +-
>  tools/binman/etype/nxp_imx8mcst.py            |  6 ++-
>  tools/binman/ftest.py                         | 49 +++++++++++++++++++
>  3 files changed, 55 insertions(+), 2 deletions(-)
>
> diff --git a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt b/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
> index 163e6c600a2..774c7a49d8b 100644
> --- a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
> +++ b/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
> @@ -180,7 +180,7 @@ Note that environment variables override DT properties.
>  +--------------------+-------------+------------------------------------------------------------------+
>  | nxp,img-crt        | IMG_KEY     | full path to the IMG Key IMG1_1_sha256_4096_65537_v3_usr_crt.pem |
>  +--------------------+-------------+------------------------------------------------------------------+
> -| nxp,fast-auth      |             | enable fast authentication method                                |
> +| nxp,fast-auth      | FAST_AUTH   | enable fast authentication method (FAST_AUTH=1)                  |

Should we mention that FAST_AUTH=0 disables here?

>  +--------------------+-------------+------------------------------------------------------------------+
>  | nxp,srk-crt        | SRK_KEY     | full path to the SRK Key SRK1_sha256_4096_65537_v3_ca_crt.pem    |
>  +--------------------+-------------+------------------------------------------------------------------+
> diff --git a/tools/binman/etype/nxp_imx8mcst.py b/tools/binman/etype/nxp_imx8mcst.py
> index 02ef9c25586..860b6323fbd 100644
> --- a/tools/binman/etype/nxp_imx8mcst.py
> +++ b/tools/binman/etype/nxp_imx8mcst.py
> @@ -80,7 +80,11 @@ class Entry_nxp_imx8mcst(Entry_nxp_imxcst):
>          self.loader_address = fdt_util.GetInt(self._node, 'nxp,loader-address')
>          self.srk_index = os.getenv(
>              'SRK_INDEX', fdt_util.GetInt(self._node, 'nxp,srk-index', 0))
> -        self.fast_auth = fdt_util.GetBool(self._node, 'nxp,fast-auth')
> +        fast_auth = os.getenv('FAST_AUTH')
> +        if fast_auth is not None:
> +            self.fast_auth = fast_auth == '1'

Should we be strict about the false value too? I.e. FAST_AUTH=y would disable
it right now.

> +        else:
> +            self.fast_auth = fdt_util.GetBool(self._node, 'nxp,fast-auth')
>          if not self.fast_auth:
>              self.csf_crt = os.getenv(
>                  'CSF_KEY', fdt_util.GetString(self._node, 'nxp,csf-crt',
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 567ffa96b2b..07c89f68562 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8252,6 +8252,55 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          config.read(cfg_fname)

Should we use _ReadNxpImx8mCSTConfig() here too?

-- 
David Lechner <dlechner@baylibre.com>
