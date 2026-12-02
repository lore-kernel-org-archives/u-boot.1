Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E2D606A335
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 21:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nYmOg0kP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HM+i8jEx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B82E0505CA;
	Wed,  2 Dec 2026 21:41:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fn9A7Hvu4mmC; Wed,  2 Dec 2026 21:41:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 14903505B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796247680;
	b=NzUFxWTI5+IES2SkurlWGC6PKLIIDf9Ha3JKEkz4ZPD+T0eRpgkOwrW0yfunm0LuAtCb
	 yR19H5fzmLRpEWVP5mNkzmtI/bgX2cH3uRnsiXxgRjcau7iPlcn9mOzH6IsMqvJDYn7ZB
	 I5ACIRSSz88PGSWTHAzenzVtCHEfdt2G6SRkslQvSXhHut7+4QyY7Dmhe2g0rKVv9GctA
	 bIha1sPDW2X9JA0VM1+Uq2CLeMFcLmkaSV62BviTfuR5K6XfHBn8KkyhpOgz9m+8B4OoU
	 6hdFYoZPhRYJi9esLL1eSYn0zdjyGPtbHtbvNayCeWgg+lCPvxAsgdlNgsXNlMwPJLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796247680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UwbSy32MNi9w0pZrdAhUtWf4O9VXhN3Edrx5JZRZW6w=;
	b=dxyO5Ihu9D4+ZZRu+WYXsE+vRPCPIeljATWY1SWlBImoeGBBpZPOc0jjCwZSYWj9dvDD
	 pgmua0aG91Zj06VyQcEWhfxyyhf1MkLLYH2xdSu2LksPAlYnDb+GC1OkwEhFgk5nxp677
	 DbGE850BLZW2Npn2LyEE2YVfOBBa1Iio06vaokmryJwV/PdLhdul4tw/2hCE8QAedxEQT
	 eFHp4JCXdMDEYwAsmsXu/M7pp6QQb84+wNeWm2twz5MEQDIJ1OX3hcUl12tUQTWJELcdp
	 cFBYzjZWw/ELF7QxDUy6vcbrXqkVotUrTQqkThnbSK3LLXqA3IIkGKLwjSuUq5ax+Tw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796247680;
	bh=UwbSy32MNi9w0pZrdAhUtWf4O9VXhN3Edrx5JZRZW6w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nYmOg0kPU9YfV+ani4DwGU4LaBwC8AfAayulqeblPuCXozPMBkNWy0qZCQ3JbGG54
	 kLpny8w5I0x0qpQMrsd2BlSecCIkAaxMUaPwVLHTx2IBWwckTgHznkv1glB4kmVh6z
	 FY68fGT5w9f01ItKcLeJrgtloCrjSHc4hRwS3w4Mte1H6VgOZTjpyfXL/yU6SH+o17
	 59g6SmKFdxaF4U3bm7TZAfWAw0m1jH6IyNnxfE9EfafcLP9eu04hlwPjvazGnj9w9L
	 G9GG1TlJWkciKPbDjAeSy//mTq3C5JvlA/yXW9EgX2wOFsd+6uQubYca6DzNw5wAnd
	 iydO2CXRM96Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14903505B5;
	Wed,  2 Dec 2026 21:41:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 302032B0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:41:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2244E87053
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:41:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l3Hs5U-zYAwA for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 21:41:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 711D787052
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=HM+i8jEx
Received: from mail-oa1-x29.google.com (mail-oa1-x29.google.com
 [IPv6:2001:4860:4864:20::29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 711D787052
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:41:17 +0000 (UTC)
Received: by mail-oa1-x29.google.com with SMTP id
 586e51a60fabf-48eee44b908so7414194fac.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796247677; x=1796852477;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UwbSy32MNi9w0pZrdAhUtWf4O9VXhN3Edrx5JZRZW6w=;
 b=HM+i8jExiHf5XbkYBf9VDvkSUdIWkckBV0yBOB9jWXgXHPXZK835dN/zLu8Y/l1yQd
 T9r9dJqL+teGJz9HTgPPBTqovd5onMFHoEI6vHE5MRaIWVg3iz7LC0Iw5Xeq3dQnlrzK
 C0I63eEUlwQ1PBfJkWbSRCEILd0XEcJoPgVYN0ujLDvusTuYY56nP998cQ/u7X+jgdST
 /1Ls3cZIdLtvUNf1F4LNwHGmYS/yFlbE1kvFp9of7J96O4l8Dap3pJKCRtvkBcmTjmhV
 76LG0vmFccp0sUMoneIxao7ETUNs4snMrdDwBEvKYtT1LB54ixy8InhJfdp8r8oP5xiS
 LqjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247677; x=1796852477;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UwbSy32MNi9w0pZrdAhUtWf4O9VXhN3Edrx5JZRZW6w=;
 b=xeEgmbxlroY917847NWAO4rYiBFPUD+vUElALvKAvb9Lkg2L8Da2376GUCn7Ux0hNG
 4xRVf6MeetjJcJtGL7f9Qrfy0ctIf3ltWdSKezoy0CDLfw6naESQ2WgZCDNK82aD2wZQ
 v3DhHcEs9m6j/kqJUTv73QaT7Ja+z4I1phYcB8QA8sl6siN3cJh/CaTzbIcrj7EkmV32
 BkL9cy7Q9t8sChCmbi7I+MUpnPPYsMu2+n8f3zIfdhCANPRnk2AwgCkmMn2hVHBFzF6W
 PjJ4zhWFwFHZzPgiACXWTPhFsxPRNZP2f4EUZAG74zZUA5l5jyQE8EshSUgTHyZk3PcZ
 qGfA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTp8HdIZ0iGMkQ0p3SKmDiDKm9q8hQgRUohcy1a4kwb/fj9fGEw7nAGkWKiZ37x6okC73e2E0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+WZmBTdHwJcFUpZyc/M1T7EofmJm6guoHDKvk0v/pPMxb/x95f
 Y1YMdM+pj7jlnFVuFZuyjMoAf59BEFnYxi6qyY2llyyyTXE52eY2FhB0F8gxmfEE2Qc=
X-Gm-Gg: AZFdTZeg+FqqImdXakAoFWvjDwMwCmpfjjylvl7p8Hw8sKHrJy2lgQE2YHpP8trsk/g
 K4pEoM7D42S6DZ523jzZrI3wXJDK8NKWQjdM+zun78W3/LhiE5rOmCwp2tvuM6NtbRJPz4h723y
 qRo8PQ+Olhxlqgrt+m+uE7a2twJQmrV9UpBTs9wMjtpMCch15nW6nP6qkA6wXYoQ/YYTUR62GQ3
 yBPz8HYtOW2bdiZmmQ/3/GwSgwNpk4nv14wLS5AjcAh5YsN9zo6pXe1t6h0aO49+4FuQU0EOSrp
 LNhsFz+7ZMYu1RbF84yJqcBGa3QKCclPX7r30LHMbJeWDQ3AwI8TvJbL28vNRr7A5Xq1clTAOlI
 6dfeePqJS2mPk6bFlD949kkkY1qIKCnGl3C+l3s3MSML5qV6BXUofoh041yB4+12/VLM4U8Enap
 tdpD3KldGBW9Yw6nTqMMnJceDtFTm2L6H1jjf21YuCCtk5vTu6r1xyn+/N7FiFfbwE17mZmPLNv
 8aYaqSquN/ivu9f+V9yyjr+iJyed4K42nimn5Qx0/6uG3jE/lDDIi/e4voKfvl9IsD3iUfHcbH7
 N1rk69qYc2DMArxBQ0SgPDdUsDoFGcWoRA==
X-Received: by 2002:a05:6809:29c:20b0:57e:b7c8:aef with SMTP id
 5614622812f47-57eb7c81298mr9193382b6e.44.1796247676770; 
 Wed, 02 Dec 2026 13:41:16 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a31928e6dsm30352768b6e.2.2026.12.02.13.41.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:41:16 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Alexey Charkov <alchark@flipper.net>, 
 Macpaul Lin <Macpaul.Lin@mediatek.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261116-ccaione-upstream-mtk-g700-usb-v4-0-2de4cf90365b@baylibre.com>
References: <20261116-ccaione-upstream-mtk-g700-usb-v4-0-2de4cf90365b@baylibre.com>
Subject: Re: [PATCH v4 0/4] Enable USB host support on the Genio 510 and
 700 EVKs
Message-Id: <179624766600.3586051.11744177985179623.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:41:06 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1324; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=XnihDMfIUzZPEcQ07qjE582ztkZe6ElhOAZWduBHNKo=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEJBznGCSAOpD83LfKUlJgU4zQF3Tt28Ci0/en
 C+xcBh0WraJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxCQcxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AJBoH/0266c7I7IfWQW8tFxrZGq3WMv8EV6yfScqjNoi
 L1T1DZO4oS4yLHiRigK50Oelh/xbC+weqDyg6GEG+6aniirARW2nyWJME+55zB1uMhPIyy9gQbF
 nMNMg/UFuZPf1vU7s/+ozu6+NuG0CkVu2e4pkEerJRr9lb6oVfdfTE8yq/l1u8+/2Rtow9hGUak
 ZYiCNmrmnuVG+X3tSgyzlFn8EMk1Np3Yfgt8HuZSN48UzRM00yqIWtlnCLg5YrGMeKqpTYMbN8A
 lfeyR/2fnlLEL1097Q88bFpNBemvgzi8xFE41Ipb/V0716jueScJJYXqUwzJvli14KSwJ9j1a0H
 j77M=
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 22:34:59 +0100, Carlo Caione wrote:
> Enable USB host support on the Genio 510 and 700 EVKs
> 
> Enable the USB-C PD host port on the MediaTek Genio 510 and 700 EVKs
> using the existing MTU3, xHCI and T-PHY drivers. Both boards share the
> same USB controller, PHY, onboard hub and connector wiring.
> 
> Two supporting changes are needed before enabling the boards: the PMIC
> wrapper must recognize fallback compatible strings, and the onboard-hub
> driver must initialize the TI TUSB8020B hub's power and reset controls.
> The remaining patches provide fixed-host settings in the shared U-Boot
> device tree and enable the required drivers in the MT8188 configuration
> fragment used by both boards.
> 
> [...]

Applied to mediatek-for-next, thanks!

[1/4] power: pmic: mtk-pwrap: honor fallback compatible strings
      commit: a54f2f2f1a577780512b1124316240deadf30093
[2/4] usb: onboard-hub: add TI TUSB8020B power and reset support
      commit: bc6836150a382fdbaf6b628ac9e6784c2ebba1a2
[3/4] arm: dts: mediatek: configure Genio 510 and 700 USB-C hosts
      commit: c46c60d355e2a7b6b9736d4e181fc1f7a6b1179f
[4/4] configs: mt8188: enable USB host support
      commit: 260eac5277fc93af8d1ff57ff6e676746489a0c7

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

