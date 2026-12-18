Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDCA606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 22:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TZ7dy4BJ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dt7sByHO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA41F40C50;
	Fri, 18 Dec 2026 22:24:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aNpInrbbpAfG; Fri, 18 Dec 2026 22:24:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18BA640C51
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797632646;
	b=Jff83T0Ys3fWpya0IrmBXWO6GKCXYD3+3R8oFSG6nDlXjrlu8i3sKt0Ux0uYevwEHYrm
	 nb7Kh22KK/0WLCbY7rytnnchyUG55+K6jfbNpxu4eVa2/uuKILiJ3fQcagZyU3VYXvVhR
	 pGDiKz0MXHZAmtecPpuNI1CyBdVXf/DOq5IyXpkQpWzkqhFuX3AHe8/II+Aa4U+sTqu5s
	 x5UA6z3V1i4211+dgW+OtN3V02IdNLKGQoQhZrORVrnSHQqA7irr4MG3GW0v3owvJ2nqW
	 2btw27y+g7ZDVkuHiDP0eRsWKghj6LV2SyhnyFx/6b6sIsheMgd5cpj5tOyk31FI/7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797632646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=adoAL5G7g2Nv7l+P1BtfXMnN0NlnH0USEe7j7cdGCx4=;
	b=IKbLD5gs/je7U7+V/S18zH8J+sGLyuSuriRI5rj6jzwqRhLgzwv1yYt9YR/ZyjXzvZB9
	 lXxOyUvh6YKhc6NUBVi5aKnGp6kP03YkVED1hvBL/YFPgWa6Qvmv6Htx9plXBD1tw75wj
	 zAe50ZhUKFiaO3hfiZjnkugSDnzedcQjNcLVOR0nlsnJGMqnmV87QzHaA0ZhHNJkg9Wxn
	 sQvhBF3km9p5MdonJtVflpETgmu3wXfCOI3csE/qnqqJpqXDKXfaZdU2ZBPswwWjPv+73
	 GILnR7pKkDXReMFEl2aT/jKScy5n53YJ5q8lA23DzLAywKsmZf3lfyT/lxPQOTpI9Kw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797632646;
	bh=adoAL5G7g2Nv7l+P1BtfXMnN0NlnH0USEe7j7cdGCx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TZ7dy4BJbJj/+CPrB9OHEJa9danYMJU6fnk6Wzmg4gkIFzW1WezhxJ8Q+GBKs7WP5
	 +efGIxSxSiXSs+4eH6oTi4zCuGi2gdIe3x+xNznfgFOtGQuHFQHqgBte2qCB/OJMIq
	 4UPbW2ioqsg9vTRTwGYiCNM/YOUjk0peCTIZVaoBdKb/rAAZD2G+E12+MyHk95nDiY
	 gIHVk4LobjlLLlI5HuygAp/UklGKRe61GRGsmO4FceXzf1CcgJPt/2Jlz3eiYIK64d
	 HDqwxjPzH4/CH4LOevVPYipGs5eAOVHORO48dt5CnZtoeASZ6LCJSG/BHLgerrUeho
	 TPNkisfRhE1XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18BA640C51;
	Fri, 18 Dec 2026 22:24:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44801364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 336F46101B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MuGdRZkI-gRi for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 22:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7017961003
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Dt7sByHO
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7017961003
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:02 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71d96a19c28so1053685eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797632641; x=1798237441;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=adoAL5G7g2Nv7l+P1BtfXMnN0NlnH0USEe7j7cdGCx4=;
 b=Dt7sByHO+sWrq2wUcHZ8kC2rnr7BBbZp4+oy9U9utLNyU4YbtYfVkgFjKqY3RV9lKf
 yCEdBRZ0K063Wh9FwHug0npEE6QMgO7XR4ClV2562R8KHIDMk4ucsOBvFAJ+SVncKSB7
 3zNITQGdL5wxLkM1OzABItzxQOUk/y8KM1g4ZAlpClLC06DJ9GlPJi1U7cOvtOyZ+x3/
 lCZ6zATwuoKpRp3QBD3JF3yqTc+8Q068tSCDiN+X8ODVBboGBbLvLCaj14KGX6j4SjjZ
 xtYthWXb1qo600fzSq9H4zwgCZuHWhW5F5GsJHlXbspruQ07F2JRqcufuxYdScLWXjwq
 A3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797632641; x=1798237441;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=adoAL5G7g2Nv7l+P1BtfXMnN0NlnH0USEe7j7cdGCx4=;
 b=GXqTyGYmtl2DKResnf4LuhCimSJDYodks5Gi6Vq8QZGHQQePSFnifurUD/0pTi7CdB
 d9HLZUSvjFU9Mp4+4abzdouHQKa9Z9h/IixLiQlfliVVMGtoq2FFOS/VOeVhpakVNyTn
 bM0YyG8z4UR1SYc9/Pk52E+VnLE7s3WmzYS6RmI5kdeDmRFvr0Kg60L0eibhLn5o9Kvc
 pmF+WRQGnvnLh0u+9hSnJgFx0aiG1DMkF9hJ8zDvueortYH6N6G1krklsXv8rEdvQ7xD
 OI66rKLGNEGA6AltIHHk7odkU5yyOjKMsfGAOe/MoR5sdNktk9aaB9yhBb5WHL2T0GjM
 KUag==
X-Forwarded-Encrypted: i=1;
 AL+hErEhYGXk/xjL7B3aLgK85fFTXbKzWFgeCy1LH4zLJD7AE3Od2i8x13+oPkyJ3OkZ8gpMRYpcLNc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFuSsnzFcKWyrIEa5W16uAqBQDEON/Sszy26euV46OEVG9b+/AF
 34+RvViY2NTmA/dLfyl3xrPkFTu8hIjGnMn7rpXjyoFurvb92+5OPBrdQRq1wSKsjsFdBdYJkoF
 +nPJUu8Y=
X-Gm-Gg: AZFdTZeJTk1MNAlYQhTdAFEmcdBuqZR1yg3hCFsgkYPLeoZpjFVepZQDZp3Oe36OtXk
 4DSzc9DNLE1fysFM4QA1us2VUZ4nrqpaQfNpktgr//GH4Vh8kn9JrxtZ2a7Q8xxf3mrm2RAr1oU
 bLchwRTqxiUpUjFPbAOAH7xPiHAYTnkgIoCMarXlAGRoBsoBnLpHyCmy4SVTss+KgdSPyZtZvvs
 XQct2dytStgA2g87HsvH6YfQsnnbrICphRe1uLpXfz54JE1NTJbhw9NcKF5W21VZ61DANO7eMoo
 7is89YPg7lHJtr+qP2cEKVzL6kO6U8W6vOcEqfDZ+G28auyc8gl+JIA//xc4uuvfjB7zMDgtOCB
 vj9XuhjAUoGjE6XFHne1p2w0hjeToag9F6loL9j/hdq5OZOWQvxQk75E2dGp4Eq7y3RHwtK+Wj+
 5xLBInw+sWnPFh1hcmXw7wgTy40jgttXfYjmmWF7ltZLzFCrwPKvojpO1swU9ckLzQBIyRZJxjp
 ldTPdA6sldD0/WD8n4nCXjOoe/n+xK07s+dewXJGGZoNZi3/krZF09DnPuMu8jT7h6CmAdSCc4+
 zY+AdhHgb7DGtNGLY1CaQbfodOAzqs1JoZHRSksRf9XtiE4/V7nZeY2rVJLACItFyt3l7QZXRjb
 fXaBHFdl1SVTOlLV21I9Gub2a
X-Received: by 2002:a4a:ee06:0:b0:6dc:8f59:6ba7 with SMTP id
 006d021491bc7-725d6579001mr4763154eaf.73.1797632641628; 
 Fri, 18 Dec 2026 14:24:01 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:acae:9385:7eab:d88e?
 ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512097ae65asm9775fac.6.2026.12.18.14.23.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 14:24:00 -0800 (PST)
Message-ID: <54913a10-d1d1-4797-969e-f2648efd5e59@baylibre.com>
Date: Fri, 18 Dec 2026 16:23:58 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Joy Zou <joy.zou@nxp.com>
References: <20261216-mt8196-spmi-v3-0-6d8c38ae3c6b@collabora.com>
 <20261216-mt8196-spmi-v3-1-6d8c38ae3c6b@collabora.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261216-mt8196-spmi-v3-1-6d8c38ae3c6b@collabora.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 5:48 AM, Arnaud Ferraris wrote:
> This driver (ported from the Linux kernel) implements 1-byte wide read
> and write operations for the SPMI-PMIF bus found on MediaTek SoCs. It
> currently supports MT8195 and MT8196.
> 

...

> +static int mtk_spmi_bus_probe(struct udevice *dev)
> +{
> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);

nit: this discards const qualifier

> +	struct pmif_bus *pbus = dev_get_priv(dev);
> +	u32 chan_offset;
> +	int ret;
> +
> +	

...

> +static int mtk_spmi_arb_bind(struct udevice *dev)
> +{
> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);

ditto

> +	struct driver *drv = DM_DRIVER_GET(mtk_spmi_bus);
> +	ofnode child, node = dev_ofnode(dev);
> +	int ret;
> +
