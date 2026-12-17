Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6298606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K/NbOHZh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs4fNYOk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 939CF8217F;
	Thu, 17 Dec 2026 16:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yQXQVY3r5cid; Thu, 17 Dec 2026 16:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E208E82057
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797524290;
	b=JLHzDf1kasBbW9BZ1GNDmHLNgfe4SrRPb+GAXYfl5Mi+2You3Gtyy5JexDwpN7pa2Qje
	 rlx7ssaa2bGkymF5Pu2vJgVGg6JurYYYR77H3ktTxfpUGpS76VWThaZqtDRkuKR3rldza
	 INqXkVGV7yypbgRiwz693jWhEPYussUrGyDknAvEoolJ/wZ/V7olGpjBNCCJEXMHU8FS2
	 DAG1gzfxCdI8EYwx+FD80k09ZOISFBGZ9phbeKvHejDyRpBG1bQKmPyJEuw1xlJ9ZYH5q
	 cf7valZsLnPgVyw8RILU8/Rw4IZWl6jFa5IDDYu/jDSH10DCAfIiU28K6/rpR5A7Ptg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sZh+//zcGHCPU+0Yen6pS5TReomn+Y4JIf/dawkrEgc=;
	b=EkINcHVenR8DNTVSm/p7XoiHR/FSP6cM/iL6pANBP1nbiBUb6TY9G94z52usrTEkLOwn
	 3zQui0wqsyK4ZoFRlRs+tF5mvQY3X7ds7u6iSRXfhGkdIGE0cqMW2WhDeNDgA7LQOqw27
	 4gHpBiFA8fTcKfpWN+OG5ZWO35IHJ+hthLUgfz8M/wAnifF/4+Rmtv6kxnhSt3zwzOtCg
	 YJXs4QyOMdB/PwPyATnsBQ+qqFjOmQ7ocNBFBb6w68YNBWQvqiplWK0f94bD0499O1UXa
	 AWvYX212QnjI1K21RoDGI2iXcji+jjZm6tQlGyEqA3zIGh/3hAoo9/RRiGFc3g1oSjg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs4fNYOk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797524290;
	bh=sZh+//zcGHCPU+0Yen6pS5TReomn+Y4JIf/dawkrEgc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K/NbOHZhpAi/cYwFfZBfKSC0Y0s44atb0rmrlSFTdBtxZnyxtD5aok9ljluJvS/Js
	 FCAgpBUWtfpw4Sg7IkB583YuGdc7uqt8W2yVReJWhR2r45KPYmb/7mL8R5xEBzypjm
	 IcwUtzPrDP9JRBeMx5QWzbTd4xxYEcxNYZsAl/0wf5sAA3cgTwOy9oqh8ktmBV++VW
	 1Ku4I9XZXzA+Q39mj2yePCZJM4RvgW9wAmGkUDKRCnFu5ZEvNjhZqLGlIuP6hj2t6i
	 7brXfLaYencPTIQrmDla8sUuB0jPB9t5xI0QvB9ARnw/4wlsUxNygGZS9VjP36Qm0I
	 3uKE7F0xAmE7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E208E82057;
	Thu, 17 Dec 2026 16:18:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 05381111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:18:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB21C82092
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KifWmHig6ZpL for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:18:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 388D181EDF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Gs4fNYOk
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 388D181EDF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:18:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4EA31601B7;
 Thu, 17 Dec 2026 16:18:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E4C1F000D9;
 Thu, 17 Dec 2026 16:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797524286;
 bh=sZh+//zcGHCPU+0Yen6pS5TReomn+Y4JIf/dawkrEgc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Gs4fNYOkCxPOAy3xJqYSlzvsVi9t579jZzDvjEdr7XJ35jsbn3ALDmMlEruqEFDsq
 SlIUZOcVkGZDTsHMYN90lSXQx2EZ2Jj9myxjraY3AHHl28eWVFvJ4iWKvHI0mk70qT
 MdxjOT8fBM7hFIuXwFz2o4yEs2XhcSR/pMEVZJdl/Se+jbCDGjXlHLrVjKtdo7UE1g
 y76fDBDVEZWpXj3IcSpT/p0IMMksuwKv0E9SzCscKo6tc0N16T+Zmre56Ib2fqRpyR
 1Nxhw2GxHPmG7+9/f6M9ClWUP60OKpvS1xGEIUFY4hSSThHHP+4BO9/YdI9rluk3jT
 uIBCI4UKvFHtA==
Message-ID: <9ed31461-f29c-4156-bf4b-326588913d11@kernel.org>
Date: Thu, 17 Dec 2026 18:17:54 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm: Remove gurnard board
To: Tom Rini <trini@konsulko.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>, cristian.birsan@microchip.com,
 patrice.vilchez@microchip.com, u-boot@lists.u-boot-project.org
References: <20261113154504.1213229-1-trini@konsulko.com>
 <c866b80f-81ca-4192-a128-19b3f9de76ee@linaro.org>
 <9a0761f0-f16a-4dd7-b197-5502dbec8d7e@kernel.org>
 <20261217160724.GA1157319@bill-the-cat>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261217160724.GA1157319@bill-the-cat>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 18:07, Tom Rini wrote:
> On Sat, Nov 14, 2026 at 08:53:08AM +0200, Eugen Hristev wrote:
>> On 11/13/26 19:31, Neil Armstrong wrote:
>>> On 11/13/26 16:45, Tom Rini wrote:
>>>> This board no longer has an active maintainer. Furthermore, it seems to
>>>> been untouched, aside from global changes, since introduction 10 years
>>>> ago.
>>>>
>>>> Signed-off-by: Tom Rini <trini@konsulko.com>
>>>> ---
>>>> I'm not sure how popular this board was, so if someone just wants to
>>>> pick up maintainership instead that's great.
>>>>
>>>> Cc: Eugen Hristev <ehristev@kernel.org>
>>>> ---
>>>>   arch/arm/mach-at91/Kconfig            |    1 -
>>>>   board/bluewater/gurnard/Kconfig       |   15 -
>>>>   board/bluewater/gurnard/MAINTAINERS   |    6 -
>>>>   board/bluewater/gurnard/Makefile      |    9 -
>>>>   board/bluewater/gurnard/gurnard.c     |  426 ----
>>>>   board/bluewater/gurnard/splash_logo.h | 2619 -------------------------
>>>>   configs/gurnard_defconfig             |   63 -
>>>>   include/configs/snapper9g45.h         |   65 -
>>>>   8 files changed, 3204 deletions(-)
>>>>   delete mode 100644 board/bluewater/gurnard/Kconfig
>>>>   delete mode 100644 board/bluewater/gurnard/MAINTAINERS
>>>>   delete mode 100644 board/bluewater/gurnard/Makefile
>>>>   delete mode 100644 board/bluewater/gurnard/gurnard.c
>>>>   delete mode 100644 board/bluewater/gurnard/splash_logo.h
>>>>   delete mode 100644 configs/gurnard_defconfig
>>>>   delete mode 100644 include/configs/snapper9g45.h
>>>>
>>> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
>>>
>>> Thanks,
>>> Neil
>>
>> Adding to CC some people who might know if this board is still being
>> used or not.
> 
> Is it OK to drop this, then? Thanks.
> 

Acked-by: Eugen Hristev <ehristev@kernel.org>


