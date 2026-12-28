Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12799606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 22:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rZ4lSdDx;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ViucaCtJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8025404C8;
	Mon, 28 Dec 2026 22:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xaEqdtiafDqK; Mon, 28 Dec 2026 22:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 27A3C403E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798497954;
	b=hRMkl/5d3xbBZg6Y1J3bSzGQFA7CpV6B/BR50ZzXe2ecOLB3EgoNhyKNfj13y1JzoVWj
	 zdGD7qTQd9keenFxfMnukICjNcbI5xPnE2ebQMQSzoULHuYTVpWmRkJbknlUbk4FS0FY2
	 OU2lvyWySB/U+NT4ScJaLqRUvotT1nHrvnEffS461oBzjPYMVpG13b7fkVaAibeSmyShx
	 tLPVM8Z3MPVUHlU7tmgy1EjzWTd93aALqs4m21F4ZtABPsRDHgTos9dhjpIPDxN11dc2g
	 VnE5yez9t2hQIbJUpA+jPP4ae2L+IDNbiEblpYfHpEfcK1BZ+EPTzaiSFMt8CI4CBGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798497954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=r7tUq11vc853AdNXbf9FnyRxw2awTaXezAueVnF47wM=;
	b=jwUalmlpIKKk4erOkoX90Gu8o4AFtl7STJok1EWjCGTQIIXdJYtBzBAQKdKeLw+AFKGA
	 N6E/BIArnrnUFSsluO2zx5u8tujkVAN+vREedTwQg0TKAIk3jtNO7ioPUAP6d0OvVlDN4
	 j5uF5V6cy6TuPeSzETa98nA0hdlh4McG4FHKeSahohxNK4Oc8u5IEthna9wGbJX3QHEe3
	 TKPGULVq73AhogyzjAaMMjXWv4f81MVBTztAGC31d7JvL9sLtazE8t1Frq6cEio8PnEjA
	 83fvA5jkJXDg6XDfxgX0nA5+fjW7G6A1eiDUnSpRLhCUk+2wTA/osGSBNMgrxyRuf9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798497954;
	bh=r7tUq11vc853AdNXbf9FnyRxw2awTaXezAueVnF47wM=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rZ4lSdDx6unXq2vSK1LjVk6tbz2l1VMXlJynyRjIBwBL9ZwQ10DEqMpAeiGjcpVBZ
	 Y49kdHoO0e1CZ2gZWyTffvPbrOjeZtpA3/6nLh8fOisfJ8NtOYRc1aUohcag+nSIgk
	 3WQ3Tc1mNTOPZNWIKf80dV1QFkUqzaZZ8i+YEJhL6/DzW0RgJNwuWdO2ZtpBCihNgR
	 3D4VIcEjIajF4OjIw6Jd/QopnbudNqDAQ0tJgor5k5ge0DTTTt9jQDw8ryCzKyH82Y
	 xeeZqyENqTrpZMLgpH8AUshoDd3jmnyc+1YwhDy6jqf+mrFg4VeIJJYEHHsw17XcJ0
	 MlCRqeBB69yYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27A3C403E1;
	Mon, 28 Dec 2026 22:45:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49445A0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 22:45:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EA5E80B78
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 22:45:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyRD55hRAPRh for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 22:45:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9645C80B6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=ViucaCtJ
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9645C80B6A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 22:45:49 +0000 (UTC)
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1160B401FE
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 22:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798497947;
 bh=r7tUq11vc853AdNXbf9FnyRxw2awTaXezAueVnF47wM=;
 h=Message-ID:Date:MIME-Version:Subject:To:References:Cc:From:
 In-Reply-To:Content-Type;
 b=ViucaCtJ22auIDvuaKn0ZKDVB2sREMP6ps2E+fopA7Lx8IZfsCaE1k4bGe9cudPy2
 cFWbixe48nGpr2Sj7cuf6l7GEtXvWF8Jfe0A5b8Ipwm+No9tZnLWqapKnIuN7wiuQh
 RnKwbGmUaj9Ax0xXtc49JMPXmO6eMhfaYDS5EymF0796s1+a6IBdT68GQJGtBOoYhK
 NyfeUzVF93H8mmmV6Xy1/NGZnEXeXANZqLwJWAyNuMdIFMUThzgWH4D2DxzWdAJwgK
 A6jDJ48m3iOzJntMuBEy4CtEgkjQ04/PJt0p2sjBLfGq0WstjoejeOr3E/PUxG5A12
 seSxiYZLlXmc5Lw14PZn7NnqSSuaqo0r+OeWEZoZQFe2HNCo4qMIMVZXe8DvdqknDJ
 KyBQy2k/XJ3a6RTJoKx5PfoV82yuxFYQqMdDbKj8lZWgroJM2IH9aCeZaTrc3D3lBD
 pyDVtRt9KYSIabRDmm4DY5AP6F001VnVEYpTQbocIsXjq1svormGr6khEJy7P2KSCz
 9dy6vTUsWRE2pSKhH6e7RiiIe+md9E+Mq23IKbWdCb87zjdMnu+h4HmIQvAQ/nPWYG
 YYNTtepPSKZMvD171IY7Vp1805jPVALpv5c3dJKz2eZavtmXSpOjGWniI4DuG/HOdU
 IRYlDWFxfOJYRJDnyyqECVHU=
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4eff9cc69d2so4263452f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 14:45:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798497946; x=1799102746;
 h=content-transfer-encoding:content-type:in-reply-to:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r7tUq11vc853AdNXbf9FnyRxw2awTaXezAueVnF47wM=;
 b=CWOAlQcoOANBiDBoyHOhwhGzKEOnJblS2Hf+m484aR2KI7imJCtk2G0uVSZiY2+sQ9
 0F6kxTYvcxNlZy2b8D38osAIPIgUi9BY5sd2TLpSWn1SHoI09tiMeGah1FYMSgZp2TIz
 n0Hu+8BdN+9FMolAs4vqQTYbVwTremNFO3vf0nsujW2ZD12VwtgaIIcWKmxX1c/bHNF9
 P83uk7VTh5GNknyWLpIDt58WCYm8/llmbscQO84z1s/coBI/nUEEtXky6nFVAi883YK5
 e3JCeSk0IAF+bu/SHuLMtO3n9bdfo/7dkl+XmBMjPhE9/YWdEQSw8vKXJiAW2aNyOZuw
 Zapg==
X-Gm-Message-State: AB4q+uGuQQakKT3MPekRujVWIE2ebpYZYapiLE/sq1PGnmHf8NkmQ+XN
 IEcSre7ps04+MhEe3Uuk3kKmxsAUn6DzQCGbWeJmMJaxds6bJklq7mwbHOEkCNoSbHRygdR73Wu
 5gee/y8h89khPddpvWMHuC9XilAP3x/7G0I2Lp9Mvx5bhho5rTgKxho+zUhjlkyTjlRaUGZJGlD
 o8NXjIvbcUqw==
X-Gm-Gg: AZFdTZf0miAbM2Z1FgfIeBiuZSsNloki3Xq7xKpyTlBYlGlaztgQtznFKSXtPLR9KPx
 vPE38AVqlzDyecfl0is9kzd7TH7cDPphbqq/t/ax0IoXQp5NzuzJNi9KmLlI3I+GYgegGmaCGTG
 Oo427A0cuF3vQ1AzDpMPvndxLol2sge+KgSmDnqjOeDINpF8PqdSKNv5xe8FUKEY8I7FsLRbx1o
 0FFkUEXxsilzkhJ9rtdwdSj03MVfLock8C+GuBRwP45g4b/qhXGP053s+PadQFrU93fNeV+rL0r
 CNNXphoY0/1PzXB4ztgKU8IhTfhuVyJ1gg7LLpn4p9v9rCKtMygdpwUnYlmI/w96HZcF5XptTZh
 cdklVBTdxx20Hwod/3IlKRvJrqGYFIbRr8VNEm8evuSbs84KgzDuCfWD+s+7BeEvoqh2NzPYdET
 OvRhR+PxCz5Qs2x1S5eigA3qwbug4Eyg/I9PYyl1KWE5IGt4CEnXbM0NpgVA5wxg6VmoyKi0XHx
 nqai/Rv
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id
 ffacd0b85a97d-4f00dc04f6fmr34871979f8f.43.1798497946678; 
 Mon, 28 Dec 2026 14:45:46 -0800 (PST)
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id
 ffacd0b85a97d-4f00dc04f6fmr34871959f8f.43.1798497946330; 
 Mon, 28 Dec 2026 14:45:46 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:f99a:5bad:7b0:f9ce?
 ([2a02:908:1242:30e0:f99a:5bad:7b0:f9ce])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm37240291f8f.39.2026.12.28.14.45.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:45:44 -0800 (PST)
Message-ID: <e786f58d-374e-4f49-9ced-270dc4a3a9b5@canonical.com>
Date: Mon, 28 Dec 2026 23:45:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] doc: Update docutils version for building
To: Tom Rini <trini@konsulko.com>
References: <20261223152257.1144829-1-trini@konsulko.com>
Content-Language: en-US
Cc: u-boot@lists.u-boot-project.org
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261223152257.1144829-1-trini@konsulko.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 16:22, Tom Rini wrote:
> The GitHub dependabot tool has reported a "high" and a "moderate" level
> bug with this package. Update to the patched version.
> 
> Signed-off-by: Tom Rini <trini@konsulko.com>
> ---
>   doc/sphinx/requirements.txt | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/doc/sphinx/requirements.txt b/doc/sphinx/requirements.txt
> index 5b8d0143eeda..ec7a129f07c3 100644
> --- a/doc/sphinx/requirements.txt
> +++ b/doc/sphinx/requirements.txt
> @@ -2,7 +2,7 @@ alabaster==1.0.0
>   babel==2.16.0
>   certifi==2026.10.19
>   charset-normalizer==3.4.0
> -docutils==0.21.2
> +docutils==0.23.1
>   idna==3.10
>   imagesize==1.4.1
>   Jinja2==3.1.4

Hello Tom,

While the patch looks correct regarding the reported issues, further 
changes are needed for applying the patch to origin/master:

https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/187182

ERROR: Cannot install -r doc/sphinx/requirements.txt (line 15) and 
docutils==0.23.1 because these package versions have conflicting 
dependencies.
The conflict is caused by:
     The user requested docutils==0.23.1
     sphinx 8.1.3 depends on docutils<0.22 and >=0.20

Sphinx 9.2.0 added support for docutils 0.23, cf.
https://www.sphinx-doc.org/en/master/changes/index.html.

The following seems to be the minimum diff:

diff --git a/doc/sphinx/requirements.txt b/doc/sphinx/requirements.txt
index 5b8d0143eed..4e64b0724ce 100644
--- a/doc/sphinx/requirements.txt
+++ b/doc/sphinx/requirements.txt
@@ -1,21 +1,21 @@
  alabaster==1.0.0
-babel==2.16.0
+babel==2.19.0
  certifi==2026.10.19
  charset-normalizer==3.4.0
-docutils==0.21.2
+docutils==0.23.1
  idna==3.10
  imagesize==1.4.1
  Jinja2==3.1.4
  MarkupSafe==3.0.2
-packaging==24.1
-Pygments==2.18.0
-requests==2.32.4
+packaging==26.4
+Pygments==2.21.1
+requests==2.34.2
  six==1.16.0
-snowballstemmer==2.2.0
-Sphinx==8.1.3
-sphinx-prompt==1.9.0
+snowballstemmer==3.2.1
+Sphinx==9.2.0
+sphinx-prompt==1.10.2
  sphinx-reredirects==0.1.5
-sphinx-rtd-theme==3.0.1
+sphinx-rtd-theme==3.1.1
  sphinxcontrib-applehelp==2.0.0
  sphinxcontrib-devhelp==2.0.0
  sphinxcontrib-htmlhelp==2.1.0

Best regards

Heinrich
