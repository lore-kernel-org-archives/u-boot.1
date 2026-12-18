Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7829606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 22:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aPSNX466;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RqzKNQ4I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8133882871;
	Fri, 18 Dec 2026 22:24:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NxskM8FMsnbi; Fri, 18 Dec 2026 22:24:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE0458284B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797632685;
	b=dPwQzYEDIBVO/QZpsk6kjeeQ6IStnZpymoqY9qE8cNyHf2EEs9ioKWjlxiWru39RJlPg
	 2NWVOnSzoHLDxE5TtaQ7ogPaBIBZlU9iGfZVzpBiwcJ0VQkXpWmy8cLfcqsjUlr7+xwU/
	 ZLyeVAEwHhqodIIg1va5Mmnv1Q0QCedp5sJ/5S2HcmFZxED3hsgEm5AnYUt06pLuUAQ3h
	 t6sfQZBNQl53eGUWsIKdGBb9lMyXFUiSWAkW9SCaRzawlAPJdo4n3la4YLhmmvn8evKBo
	 1P3bl/sNW01vK5G/NKx3nhQRzhl8mX/rzLREi6coSJVaRqTY8Hwx5DX3Qp5hsLJ10mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797632685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XEPEFXYVZX+bEpxp9zI4cLA33FyqRy1PK63+jO6FKHY=;
	b=D7p8Bpusk7YcCFHPjN64JKymlY7k8FsrBiAwwSX01p3w/0VDqKy1ap5c183KRr3CMRYo
	 lp39U+V0VZOlT3ADPPjUVDvJL+1kbsq5US3SlfPmI8z137mvD6DA81TFHAikHrvVTAef8
	 9wSXRBfiL7j/6eYbdlLl/yfsel/g8AIgimxBjyyeOt1DXsVNa3FMcpLAbV8xweOyCuIcf
	 Pv9UrZoSw4WyF4amibddtrFZRFMNl2Jjh6wFV+eX39BSm+aDLz+JmzqgOR222qknPZjsK
	 K0lXu7v+GJlDz5u4Ar0i0Qgef3YPBONsYjh+0TvWUMYOWnVorT53bISY/oky8NLo1ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797632684;
	bh=XEPEFXYVZX+bEpxp9zI4cLA33FyqRy1PK63+jO6FKHY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aPSNX466ug9rkJpqDmQ3fpi/oxNAKciWWIT0rp+KMA0P1YPj3K6Gf3ThnW5pYRrgc
	 38Y0kghlQIte9XyFrQS9VVqm2vBNMf4LN0LdvQ/FTV/WtFR7TETW2hwzI97cGhxJtO
	 Bi7fhE2ctmTdOoalblqc6LzMONhdhJ5OaPMBAc6pKWUutWENvutrQSOG0n3cJLf8U7
	 J3dg4MgBACZlkTiH7pLl1BTC9gW5KZQei+GRHsl+/I9/Atza3mdppgDOoIS+ffMe3h
	 AJXjT3Pybde0NF0iyAPlBTQDQSAUlHhlGj1UMIGvhf5+h/XDTjKWb1Py2mIJC173Gr
	 8HAveI0oilacQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE0458284B;
	Fri, 18 Dec 2026 22:24:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23AA09DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15FEA6101B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yGSmRnn4OQ01 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 22:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BFBA61003
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RqzKNQ4I
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5BFBA61003
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:24:42 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-48ed0b68895so1669631fac.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797632682; x=1798237482;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XEPEFXYVZX+bEpxp9zI4cLA33FyqRy1PK63+jO6FKHY=;
 b=RqzKNQ4IThQLaA2eE3p+2R4CPcJf+uW7ZD13ewChEBSSmOdJ2siTQDc5thJ8r7lTju
 1+dUP7dwrBQ513UoaVl05/5fFMRDHeek7zLwY6mhfdyrZ3XHhi9mr32EjOnhQkXeihXW
 +xrt3BWkCMrw8D1LBLxfeKJtJwaLVWlWTcrFPm9StkL8bnlJmlSxipXiBSr82DzGtu2A
 ArZ0QY76GvmfVtPMsBD9hJg1GvwNrny3/kaUh73BuJ1urANMuWITBHUKb7jrSKExR8zF
 xZlBACvM2aHRGitR7E3WFYjDqxyKnnTJHWpfcJnHMP+QWsi0b+90+H/tTlzsE4F3FZir
 bZxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797632682; x=1798237482;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XEPEFXYVZX+bEpxp9zI4cLA33FyqRy1PK63+jO6FKHY=;
 b=q/tnrq0vAGuo9ZPbIzgDvO7Vjl14Ak38mhrzrVDq4Lh4nAjSkYd7W5l9ubzvX99bgi
 m2ZeuiyoJ5XSkBoSHvCidNDrU5v3tMGrdYFdDYdMQLZIaIIFh7V4K8B56J8elgC2L3R9
 3NoTHzraIxx7KV+3De8iauhG5Sjc4upYQhvJh/7ws5RuI2mzi1w6rY4F+QiZQcOsxeyI
 AZWkkdXuUd2tKtm1Zaqaqd7Qy0ZQsdU2TUVe2s1mZFhiP4Dag2QxgvPTbGrQHdU5jGlu
 4o2WC80weNuGGRHupOkFsnhNBo9sCfa1Q3Yk4/jkquMo5zJFlYAm4F7/Sd371/z7WpXs
 PImw==
X-Forwarded-Encrypted: i=1;
 AL+hErHYqxSb4Np5dPUHenpD6GbWK0g9rtiIfVCouSHqIUAxWAk9+JsoEBlfAHYmq1mm/P/quqVr1/A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHxcd5zHbNe5u8n1sOlq05HhHdZ40V31rpZpTktblVyph3Zni+6
 ZTq3kywz2mwLFKl34ZzWqk59ilGPUrx2oJ8EECjr/wTjCcR/vMcuW/6VgL3JsU4pAVg=
X-Gm-Gg: AZFdTZdS32071QrNCx+DTt52rJzLqWrypqjRLT7ldBLlssRCPG8H+qOBudIZXaRBrrx
 dtEMOD+d0eqcO5R/kxLEdcnaHCvr1wMhjMAGK1ln9hQ4q32KDyck53ygxQ86JpwoV+VpFwhLZGA
 cfSGaS2r03as6nlwMmFsvEkVTZHlmPzVcJPLVpXZJ6uDrcReQPRWdsaQDatzPJiEUS586lFtH6d
 Ryvs/nr646QngdlGyxS7RgeeSIfQ8jGaho/alJ8ncZ8XJOLA8gHw0OklN+65g8ThuhNMs2du/NH
 JkJ0qfa4tg/Uu/ktLBOXiWKBWVWZ+F8slBkHmPpVyvxbj8fXuzBm5r31gnxsnngIdirQ5UrLaSx
 NSbn4VBksX1Lmy6q3JvWHRRXIsy2oRLVgZCZh9LZOQY3VJmjWIv47AABd7NaHoM1P+KURq0dEJB
 cp/L76wOhIeQtUVPrSfIxrPer6kxOpQJvF3xM4dO/1X1tdXoKFkPxCwfVT2RGx+wFn96k5MUAJA
 f8TkG4zEjcbT4lztE3B1fndFBSsqm0uIZB69JkSiUlwRTLcoAGh3TREe93kQI8foLhWY3p3ys/X
 J6deJa11ZtDddbTW3nw7PvtL4A01RYjo02gn020PHojCIo248xh84igLi/ODWIkx44VSYjPdGM+
 t1jBQj7dg90cLa1vmyTXJSt68
X-Received: by 2002:a05:6808:c1ba:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-58542b0e214mr100480b6e.37.1797632681841; 
 Fri, 18 Dec 2026 14:24:41 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:acae:9385:7eab:d88e?
 ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58424b8a72bsm1770081b6e.6.2026.12.18.14.24.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 14:24:41 -0800 (PST)
Message-ID: <702a57e1-b0be-4648-86bf-f7aa8a3b8df0@baylibre.com>
Date: Fri, 18 Dec 2026 16:24:39 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] drivers: add support for MediaTek PMICs over SPMI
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
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261216-mt8196-spmi-v3-0-6d8c38ae3c6b@collabora.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 5:48 AM, Arnaud Ferraris wrote:
> This series adds the drivers required to use the PMICs used on the Genio
> Pro 5100 EVK, based on the MT8894 SoC (derived from MT8196).
> 
Reviewed-by: David Lechner <dlechner@baylibre.com>

